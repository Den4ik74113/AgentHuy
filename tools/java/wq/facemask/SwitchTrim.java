package wq.facemask;

import android.media.Image;
import android.media.MediaCodec;
import android.os.Bundle;
import java.nio.ByteBuffer;

/**
 * Drops the frozen picture that follows a recorded camera switch.
 *
 * <p>Some devices keep showing the old camera frame for a while after
 * switching cameras while recording.  The recorded file contains duplicated
 * static frames with normal timestamps, so playback visibly freezes before
 * the new camera starts moving.  Python records the wall-clock switch times
 * (scaled to the file timeline) and calls {@link #configure(String)} with
 * {@code "maxCutMs;switchSec;switchSec..."}.  Inside the first
 * {@code maxCutMs} after each switch, {@link #observe(Image,
 * MediaCodec.BufferInfo, MediaCodec)} drops frames that are identical to the
 * previous one, stopping at the first changed frame and requesting a sync
 * frame there so the kept bitstream does not reference the dropped GOP.</p>
 *
 * <p>{@link #keepVideo(MediaCodec.BufferInfo)} and
 * {@link #keepAudio(MediaCodec.BufferInfo)} skip the samples that belong to
 * those intervals and shift the remaining timestamps by the removed
 * duration, so video and audio stay in sync and split parts keep their
 * offsets.</p>
 */
public final class SwitchTrim {

    private static final long US = 1000000L;
    private static final int GRID = 24;
    private static final int MAX_SWITCHES = 32;

    private static long[] switchesUs = new long[0];
    private static int switchCount;
    private static int nextSwitch;
    private static long maxCutUs;

    private static boolean windowActive;
    private static long windowSwitchUs;

    private static boolean cutActive;
    private static long cutStartUs;
    private static long cutCapUs;

    private static long[] cutStarts = new long[0];
    private static long[] cutEnds = new long[0];
    private static int cutCount;

    private static boolean prevValid;
    private static byte[] prevSample = new byte[0];
    private static int prevWidth;
    private static int prevHeight;

    private SwitchTrim() {
    }

    /** Parses {@code "maxCutMs;switchSec;switchSec..."}.  Empty disables. */
    public static synchronized void configure(String spec) {
        resetCutState();
        switchesUs = new long[0];
        switchCount = 0;
        nextSwitch = 0;
        maxCutUs = 0L;
        if (spec == null) {
            return;
        }
        String text = spec.trim();
        if (text.length() == 0) {
            return;
        }
        String[] parts = text.split(";");
        long capMs;
        try {
            capMs = Long.parseLong(parts[0].trim());
        } catch (Throwable ignored) {
            return;
        }
        if (capMs <= 0L) {
            return;
        }
        // Keep a malformed setting from cutting an unreasonable chunk.
        if (capMs > 10000L) {
            capMs = 10000L;
        }
        long[] found = new long[MAX_SWITCHES];
        int n = 0;
        for (int i = 1; i < parts.length && n < MAX_SWITCHES; i++) {
            try {
                double sec = Double.parseDouble(parts[i].trim());
                if (sec < 0.0 || Double.isNaN(sec) || Double.isInfinite(sec)) {
                    continue;
                }
                found[n++] = (long) (sec * US + 0.5);
            } catch (Throwable ignored) {
            }
        }
        if (n == 0) {
            return;
        }
        for (int i = 1; i < n; i++) {
            long value = found[i];
            int j = i - 1;
            while (j >= 0 && found[j] > value) {
                found[j + 1] = found[j];
                j--;
            }
            found[j + 1] = value;
        }
        int unique = 0;
        for (int i = 0; i < n; i++) {
            if (unique > 0 && found[i] - found[unique - 1] < 50000L) {
                continue;
            }
            found[unique++] = found[i];
        }
        switchesUs = found;
        switchCount = unique;
        maxCutUs = capMs * 1000L;
    }

    /** Drops configured switches and detected cuts after a video run. */
    public static synchronized void clear() {
        configure("");
    }

    private static void resetCutState() {
        windowActive = false;
        windowSwitchUs = 0L;
        cutActive = false;
        cutStartUs = 0L;
        cutCapUs = 0L;
        cutStarts = new long[0];
        cutEnds = new long[0];
        cutCount = 0;
        prevValid = false;
        prevSample = new byte[0];
        prevWidth = 0;
        prevHeight = 0;
    }

    /**
     * Observes one decoded frame.  Called before the frame is rendered and
     * encoded; never throws into the native pipeline.
     */
    public static void observe(Image image, MediaCodec.BufferInfo info,
                               MediaCodec encoder) {
        try {
            if (image == null || info == null || maxCutUs <= 0L || switchCount == 0) {
                return;
            }
            long pts = info.presentationTimeUs;
            if (pts < 0L) {
                return;
            }
            int width = image.getWidth();
            int height = image.getHeight();
            byte[] sample = sampleLuma(image, width, height);
            if (sample == null) {
                return;
            }
            boolean same = false;
            if (prevValid && prevWidth == width && prevHeight == height
                    && prevSample.length == sample.length) {
                same = isStatic(prevSample, sample);
            }
            prevValid = true;
            prevWidth = width;
            prevHeight = height;
            prevSample = sample;

            if (cutActive) {
                if (pts >= cutCapUs) {
                    if (closeCut(cutCapUs)) {
                        requestSync(encoder);
                    }
                    consumeSwitchesBefore(cutCapUs);
                } else if (same) {
                    return;
                } else {
                    if (closeCut(pts)) {
                        requestSync(encoder);
                    }
                    consumeSwitchesBefore(pts);
                }
            }
            armIfDue(pts);
            if (!windowActive) {
                return;
            }
            if (pts >= windowSwitchUs + maxCutUs) {
                windowActive = false;
                return;
            }
            if (same) {
                cutActive = true;
                cutStartUs = pts;
                cutCapUs = windowSwitchUs + maxCutUs;
                windowActive = false;
            }
        } catch (Throwable ignored) {
        }
    }

    private static void armIfDue(long pts) {
        while (!windowActive && !cutActive && nextSwitch < switchCount) {
            long at = switchesUs[nextSwitch];
            if (at > pts) {
                break;
            }
            nextSwitch++;
            if (pts < at + maxCutUs) {
                windowActive = true;
                windowSwitchUs = at;
                break;
            }
        }
    }

    private static void consumeSwitchesBefore(long endUs) {
        while (nextSwitch < switchCount && switchesUs[nextSwitch] < endUs) {
            nextSwitch++;
        }
    }

    private static void requestSync(MediaCodec encoder) {
        if (encoder == null) {
            return;
        }
        try {
            Bundle params = new Bundle();
            params.putInt(MediaCodec.PARAMETER_KEY_REQUEST_SYNC_FRAME, 0);
            encoder.setParameters(params);
        } catch (Throwable ignored) {
        }
    }

    private static boolean closeCut(long endUs) {
        if (!cutActive) {
            return false;
        }
        cutActive = false;
        if (endUs <= cutStartUs) {
            return false;
        }
        if (cutCount >= cutStarts.length) {
            int size = cutCount == 0 ? 8 : cutCount * 2;
            long[] starts = new long[size];
            long[] ends = new long[size];
            System.arraycopy(cutStarts, 0, starts, 0, cutCount);
            System.arraycopy(cutEnds, 0, ends, 0, cutCount);
            cutStarts = starts;
            cutEnds = ends;
        }
        cutStarts[cutCount] = cutStartUs;
        cutEnds[cutCount] = endUs;
        cutCount++;
        return true;
    }

    /** Returns false for a removed video frame; shifts kept timestamps. */
    public static boolean keepVideo(MediaCodec.BufferInfo info) {
        return keepSample(info);
    }

    /** Returns false for audio inside a cut; shifts the kept timestamps. */
    public static boolean keepAudio(MediaCodec.BufferInfo info) {
        return keepSample(info);
    }

    private static boolean keepSample(MediaCodec.BufferInfo info) {
        try {
            if (info == null || maxCutUs <= 0L || (cutCount == 0 && !cutActive)) {
                return true;
            }
            long pts = info.presentationTimeUs;
            if (isDropped(pts)) {
                return false;
            }
            long removed = removedBefore(pts);
            if (removed > 0L) {
                info.presentationTimeUs = pts - removed;
            }
            return true;
        } catch (Throwable ignored) {
            return true;
        }
    }

    private static boolean isDropped(long pts) {
        for (int i = 0; i < cutCount; i++) {
            if (pts >= cutStarts[i] && pts < cutEnds[i]) {
                return true;
            }
        }
        return cutActive && pts >= cutStartUs && pts < cutCapUs;
    }

    private static long removedBefore(long pts) {
        long total = 0L;
        for (int i = 0; i < cutCount; i++) {
            long start = cutStarts[i];
            if (pts <= start) {
                continue;
            }
            long end = cutEnds[i];
            if (end > pts) {
                end = pts;
            }
            if (end > start) {
                total += end - start;
            }
        }
        if (cutActive && pts > cutStartUs) {
            long end = pts < cutCapUs ? pts : cutCapUs;
            if (end > cutStartUs) {
                total += end - cutStartUs;
            }
        }
        return total;
    }

    private static byte[] sampleLuma(Image image, int width, int height) {
        try {
            Image.Plane[] planes = image.getPlanes();
            if (planes == null || planes.length == 0) {
                return null;
            }
            Image.Plane plane = planes[0];
            ByteBuffer buffer = plane.getBuffer();
            if (buffer == null) {
                return null;
            }
            int rowStride = plane.getRowStride();
            int pixelStride = plane.getPixelStride();
            if (rowStride <= 0 || pixelStride <= 0 || width <= 0 || height <= 0) {
                return null;
            }
            int gw = width < GRID ? width : GRID;
            int gh = height < GRID ? height : GRID;
            int limit = buffer.limit();
            byte[] out = new byte[gw * gh];
            for (int gy = 0; gy < gh; gy++) {
                int y = gh == 1 ? 0 : (int) ((long) gy * (height - 1) / (gh - 1));
                int row = y * rowStride;
                for (int gx = 0; gx < gw; gx++) {
                    int x = gw == 1 ? 0 : (int) ((long) gx * (width - 1) / (gw - 1));
                    int index = row + x * pixelStride;
                    if (index >= 0 && index < limit) {
                        out[gy * gw + gx] = buffer.get(index);
                    }
                }
            }
            return out;
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static boolean isStatic(byte[] a, byte[] b) {
        if (a == null || b == null || a.length == 0 || a.length != b.length) {
            return false;
        }
        long sum = 0L;
        for (int i = 0; i < a.length; i++) {
            int diff = (a[i] & 0xff) - (b[i] & 0xff);
            if (diff < 0) {
                diff = -diff;
            }
            sum += diff;
        }
        // Mean absolute luma difference <= 0.5: frozen/duplicated frames.
        return sum * 2L <= a.length;
    }
}
