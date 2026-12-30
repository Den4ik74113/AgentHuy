package wq.switchcut;

import android.media.MediaCodec;
import android.os.Bundle;

/**
 * Cuts recorded camera-switch freezes and the configured fixed interval.
 *
 * <p>Python records the wall-clock switch times (scaled to the file timeline)
 * and calls {@link #configure(String)} with {@code "cutMs;switchSec;..."}.
 * Every switch removes {@code cutMs} starting at the switch time.  In
 * addition, {@link #observe(MediaCodec.BufferInfo, MediaCodec)} looks at the
 * decoded video timestamps: when the recorder gets no frames while a camera is
 * reopening, the next frame has a long PTS gap.  That actual gap is added to
 * the cut list too (keeping one normal frame of the old camera), so a slow
 * switch longer than {@code cutMs} does not leave a frozen picture behind.
 * Overlapping fixed and gap intervals are merged.</p>
 *
 * <p>{@link #keepVideo(MediaCodec.BufferInfo)} and {@link
 * #keepAudio(MediaCodec.BufferInfo)} drop the samples inside the cut intervals
 * and shift the remaining timestamps by the removed duration, so video and
 * audio stay in sync.  A sync frame is requested at the first kept frame after
 * each cut so the encoded stream stays decodable.</p>
 */
public final class SwitchTrim {

    private static final long US = 1000000L;
    private static final int MAX_SWITCHES = 64;
    private static final int MAX_CUTS = 128;
    private static final long DEFAULT_FRAME_US = 33333L;
    private static final long MIN_FRAME_US = 5000L;
    private static final long MAX_FRAME_US = 100000L;
    // A gap over ~3 frames at 30 fps means the camera switch stalled recording.
    private static final long GAP_MIN_US = 120000L;
    private static final long MIN_TRIM_US = 40000L;
    // Never trim more than 10 s for one gap; a longer stall is likely a broken file.
    private static final long MAX_GAP_TRIM_US = 10000000L;

    private static long[] cutStarts = new long[MAX_CUTS];
    private static long[] cutEnds = new long[MAX_CUTS];
    private static int cutCount;
    private static boolean enabled;
    private static long lastPtsUs = -1L;
    private static long nominalFrameUs = DEFAULT_FRAME_US;

    private SwitchTrim() {
    }

    /** Parses {@code "cutMs;switchSec;switchSec..."}.  Empty or zero disables. */
    public static synchronized void configure(String spec) {
        cutStarts = new long[MAX_CUTS];
        cutEnds = new long[MAX_CUTS];
        cutCount = 0;
        enabled = false;
        lastPtsUs = -1L;
        nominalFrameUs = DEFAULT_FRAME_US;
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
        long[] starts = new long[MAX_CUTS];
        long[] ends = new long[MAX_CUTS];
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
            if (count >= MAX_CUTS) {
                break;
            }
            starts[count] = start;
            ends[count] = end;
            count++;
        }
        if (count == 0) {
            return;
        }
        cutStarts = starts;
        cutEnds = ends;
        cutCount = count;
        enabled = true;
    }

    /** True when configure() produced at least one cut interval. */
    public static synchronized boolean isEnabled() {
        return enabled;
    }

    /** Resets the trim intervals after a video run. */
    public static synchronized void clear() {
        configure("");
    }

    /**
     * Adds a dynamic gap cut to the sorted intervals, merging overlaps.
     * Only called from the single video pipeline thread.
     */
    private static void addCut(long start, long end) {
        if (end <= start) {
            return;
        }
        int first = 0;
        while (first < cutCount && cutEnds[first] < start) {
            first++;
        }
        long mergedStart = start;
        long mergedEnd = end;
        int last = first;
        while (last < cutCount && cutStarts[last] <= mergedEnd) {
            if (cutStarts[last] < mergedStart) {
                mergedStart = cutStarts[last];
            }
            if (cutEnds[last] > mergedEnd) {
                mergedEnd = cutEnds[last];
            }
            last++;
        }
        int removed = last - first;
        if (removed == 0) {
            if (cutCount >= cutStarts.length) {
                return;
            }
            for (int i = cutCount; i > first; i--) {
                cutStarts[i] = cutStarts[i - 1];
                cutEnds[i] = cutEnds[i - 1];
            }
            cutStarts[first] = mergedStart;
            cutEnds[first] = mergedEnd;
            cutCount++;
            return;
        }
        cutStarts[first] = mergedStart;
        cutEnds[first] = mergedEnd;
        int shift = removed - 1;
        if (shift > 0) {
            for (int i = last; i < cutCount; i++) {
                cutStarts[i - shift] = cutStarts[i];
                cutEnds[i - shift] = cutEnds[i];
            }
            cutCount -= shift;
        }
    }

    /**
     * Detects recording gaps from decoded frame timestamps and requests a sync
     * frame at the first kept frame after any cut.  Called while decoding;
     * never throws into the native pipeline.
     */
    public static void observe(MediaCodec.BufferInfo info, MediaCodec encoder) {
        try {
            if (!enabled || info == null) {
                return;
            }
            long pts = info.presentationTimeUs;
            if (pts < 0L) {
                return;
            }
            long prev = lastPtsUs;
            if (prev >= 0L && pts > prev) {
                long delta = pts - prev;
                if (delta > GAP_MIN_US) {
                    long start = prev + nominalFrameUs;
                    long end = pts;
                    if (end - start >= MIN_TRIM_US) {
                        if (end - start > MAX_GAP_TRIM_US) {
                            end = start + MAX_GAP_TRIM_US;
                        }
                        addCut(start, end);
                    }
                } else if (delta >= MIN_FRAME_US) {
                    nominalFrameUs = Math.min(MAX_FRAME_US, delta);
                }
            }
            if (pts > lastPtsUs) {
                lastPtsUs = pts;
            }
            if (encoder != null && pts > prev) {
                for (int i = 0; i < cutCount; i++) {
                    long end = cutEnds[i];
                    if (end > prev && end <= pts && cutStarts[i] < pts) {
                        requestSync(encoder);
                        break;
                    }
                }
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
