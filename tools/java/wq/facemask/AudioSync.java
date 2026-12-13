package wq.facemask;

import java.lang.reflect.Field;

/**
 * Removes the constant audio lead of exteraGram round videos.
 *
 * <p>{@code RoundVideoEncoder} anchors video presentation times to the frame
 * <em>arrival</em> time, while audio is trimmed on the {@code AudioRecord}
 * monotonic clock.  The difference between arrival and the camera
 * {@code SurfaceTexture} timestamp is the camera/GPU pipeline latency, so the
 * first encoded video frame shows content that is older than the first audio
 * sample by that latency.  The result is audio that consistently plays ahead
 * of the video.</p>
 *
 * <p>The camera timestamp and {@code AudioRecord} use the same
 * {@code System.nanoTime()} timebase.  Rewriting the snapshot arrival time to
 * the camera timestamp therefore makes the encoder's segment origin match
 * the audio clock exactly.  Times from a different timebase are detected by
 * the sanity check and left alone.</p>
 */
public final class AudioSync {

    /**
     * The camera timestamp must be a little behind the nanoTime arrival.  A
     * large gap (in either direction) means a different clock base and the
     * snapshot must be left alone; shifting video by hours would be far worse
     * than a constant audio lead.
     */
    private static final long MIN_DELTA_NS = -50_000_000L;
    private static final long MAX_DELTA_NS = 1_000_000_000L;

    private static Class<?> snapshotClass;
    private static Field sourceField;
    private static Field arrivalField;
    private static volatile boolean logged;
    private static volatile int leadMs = -1;

    private AudioSync() {
    }

    /**
     * Called from a hook before {@code RoundVideoEncoder.frameAvailable}
     * copies the snapshot.  Must stay cheap: it runs once per camera frame.
     */
    public static void fixSnapshot(Object snapshot) {
        if (snapshot == null) {
            return;
        }
        try {
            Class<?> cls = snapshot.getClass();
            if (snapshotClass != cls) {
                sourceField = cls.getField("sourceTimestampNs");
                arrivalField = cls.getField("arrivalTimeNs");
                snapshotClass = cls;
            }
            long source = sourceField.getLong(snapshot);
            if (source <= 0) {
                return;
            }
            long arrival = arrivalField.getLong(snapshot);
            long delta = arrival - source;
            if (delta < MIN_DELTA_NS || delta > MAX_DELTA_NS) {
                // SurfaceTexture timestamp is not on the nanoTime clock on
                // this device; keep the old behavior.
                return;
            }
            if (leadMs < 0) {
                long ms = delta / 1_000_000L;
                if (ms < 0) {
                    ms = 0;
                } else if (ms > 400) {
                    ms = 400;
                }
                leadMs = (int) ms;
            }
            if (!logged) {
                logged = true;
                Diag.log("sync: camera latency " + (delta / 1_000_000L)
                        + " ms -> video anchored to camera clock");
            }
            arrivalField.setLong(snapshot, source);
        } catch (Throwable ignored) {
        }
    }

    /** First measured camera latency, -1 when unknown. */
    public static int leadMs() {
        return leadMs;
    }
}
