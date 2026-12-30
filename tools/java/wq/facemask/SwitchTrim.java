package wq.facemask;

import android.media.MediaCodec;
import android.os.Bundle;

/**
 * Cuts a fixed interval after each recorded camera switch.
 *
 * <p>Python records the wall-clock switch times (scaled to the file timeline)
 * and calls {@link #configure(String)} with {@code "cutMs;switchSec;..."}.
 * Every switch removes {@code cutMs} starting at the switch time; overlapping
 * intervals are merged.  {@link #keepVideo(MediaCodec.BufferInfo)} and
 * {@link #keepAudio(MediaCodec.BufferInfo)} drop the samples inside those
 * intervals and shift the remaining timestamps by the removed duration, so
 * video and audio stay in sync.  {@link #observe(MediaCodec.BufferInfo,
 * MediaCodec)} requests a sync frame at the first kept frame after each cut so
 * the encoded stream stays decodable.</p>
 */
public final class SwitchTrim {

    private static final long US = 1000000L;
    private static final int MAX_SWITCHES = 64;

    private static long[] cutStarts = new long[0];
    private static long[] cutEnds = new long[0];
    private static int cutCount;
    private static int syncNext;

    private SwitchTrim() {
    }

    /** Parses {@code "cutMs;switchSec;switchSec..."}.  Empty disables. */
    public static synchronized void configure(String spec) {
        cutStarts = new long[0];
        cutEnds = new long[0];
        cutCount = 0;
        syncNext = 0;
        if (spec == null) {
            return;
        }
        String text = spec.trim();
        if (text.length() == 0) {
            return;
        }
        String[] parts = text.split(";");
        long cutMs;
        try {
            cutMs = Long.parseLong(parts[0].trim());
        } catch (Throwable ignored) {
            return;
        }
        if (cutMs <= 0L) {
            return;
        }
        // Keep a malformed setting from cutting an unreasonable chunk.
        if (cutMs > 10000L) {
            cutMs = 10000L;
        }
        long durationUs = cutMs * 1000L;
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
        long[] starts = new long[n];
        long[] ends = new long[n];
        int count = 0;
        for (int i = 0; i < n; i++) {
            long start = found[i];
            long end = start + durationUs;
            if (count > 0 && start <= ends[count - 1]) {
                if (end > ends[count - 1]) {
                    ends[count - 1] = end;
                }
                continue;
            }
            starts[count] = start;
            ends[count] = end;
            count++;
        }
        cutStarts = starts;
        cutEnds = ends;
        cutCount = count;
    }

    /** Resets the trim intervals after a video run. */
    public static synchronized void clear() {
        configure("");
    }

    /**
     * Requests a sync frame on the encoder for the first kept frame after a
     * cut.  Called while decoding; never throws into the native pipeline.
     */
    public static void observe(MediaCodec.BufferInfo info, MediaCodec encoder) {
        try {
            if (info == null || cutCount == 0) {
                return;
            }
            long pts = info.presentationTimeUs;
            if (pts < 0L) {
                return;
            }
            while (syncNext < cutCount && pts >= cutEnds[syncNext]) {
                requestSync(encoder);
                syncNext++;
            }
        } catch (Throwable ignored) {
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
            if (info == null || cutCount == 0) {
                return true;
            }
            long pts = info.presentationTimeUs;
            long removed = 0L;
            for (int i = 0; i < cutCount; i++) {
                long start = cutStarts[i];
                if (pts < start) {
                    break;
                }
                long end = cutEnds[i];
                if (pts < end) {
                    return false;
                }
                removed += end - start;
            }
            if (removed > 0L) {
                info.presentationTimeUs = pts - removed;
            }
            return true;
        } catch (Throwable ignored) {
            return true;
        }
    }
}
