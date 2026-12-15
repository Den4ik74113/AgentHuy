package wq.facemask;

/**
 * Time windows in which post-processing must leave the decoded frame alone.
 *
 * <p>The encoder overlay can hide the mask on a forbidden camera without
 * touching the file, but with the overlay disabled the whole video is decoded
 * and re-encoded by {@code VideoPipeline}.  A camera switch during recording
 * then produces one file that contains both allowed and forbidden segments.
 * {@code VideoPipeline} calls {@link #apply(Config, float)} for every decoded
 * frame; inside a forbidden window the configured opacity is temporarily set
 * to zero, so the engine still uploads and exports the current frame but does
 * not draw a mask on it.  The original opacity is restored for allowed
 * frames.</p>
 *
 * <p>Windows are seconds relative to the first video frame, formatted as
 * {@code "1.250-2.750;4.000-5.125"}.  The class is deliberately tiny and has
 * no Android dependencies so it can be merged into the prebuilt dex.</p>
 */
public final class MaskGate {

    private static final float[] EMPTY = new float[0];

    private static volatile float[] starts = EMPTY;
    private static volatile float[] ends = EMPTY;
    private static volatile int count;
    /** Original opacity of the config currently used by the pipeline. */
    private static volatile float baseOpacity = Float.NaN;
    /** Config whose opacity is stored in {@link #baseOpacity}. */
    private static volatile Config baseCfg;

    private MaskGate() {
    }

    /** Parses a new window list.  Called once per video, before processing. */
    public static synchronized void configure(String spec) {
        baseOpacity = Float.NaN;
        baseCfg = null;
        starts = EMPTY;
        ends = EMPTY;
        count = 0;
        if (spec == null || spec.trim().length() == 0) {
            return;
        }
        String[] parts = spec.trim().split(";");
        int n = 0;
        float[] startBuf = new float[parts.length];
        float[] endBuf = new float[parts.length];
        for (String part : parts) {
            int dash = part.indexOf('-');
            if (dash <= 0 || dash >= part.length() - 1) {
                continue;
            }
            try {
                float a = Float.parseFloat(part.substring(0, dash).trim());
                float b = Float.parseFloat(part.substring(dash + 1).trim());
                if (b <= a) {
                    continue;
                }
                startBuf[n] = a;
                endBuf[n] = b;
                n++;
            } catch (Throwable ignored) {
            }
        }
        if (n == 0) {
            return;
        }
        // Keep the windows sorted: configure() is called once per video, the
        // per-frame lookup then only scans a short sorted array.
        for (int i = 1; i < n; i++) {
            float a = startBuf[i];
            float b = endBuf[i];
            int j = i - 1;
            while (j >= 0 && startBuf[j] > a) {
                startBuf[j + 1] = startBuf[j];
                endBuf[j + 1] = endBuf[j];
                j--;
            }
            startBuf[j + 1] = a;
            endBuf[j + 1] = b;
        }
        starts = startBuf;
        ends = endBuf;
        // Volatile write publishes the arrays and the reset baseOpacity.
        count = n;
    }

    public static synchronized void clear() {
        baseOpacity = Float.NaN;
        baseCfg = null;
        starts = EMPTY;
        ends = EMPTY;
        count = 0;
    }

    /**
     * Applies the gate to one decoded frame.  Called from VideoPipeline from
     * the decoding thread, so it must never throw.
     */
    public static void apply(Config cfg, float seconds) {
        int n = count;
        if (cfg == null || n == 0) {
            return;
        }
        // A post-processing mask switch installs a new Config object.  The
        // restored opacity must come from that mask, not from the first one.
        if (cfg != baseCfg) {
            baseCfg = cfg;
            baseOpacity = cfg.opacity;
        }
        float[] a = starts;
        float[] b = ends;
        boolean hide = false;
        for (int i = 0; i < n; i++) {
            if (seconds >= a[i] && seconds < b[i]) {
                hide = true;
                break;
            }
        }
        cfg.opacity = hide ? 0.0f : baseOpacity;
    }

    public static synchronized boolean blocked(float seconds) {
        int n = count;
        float[] a = starts;
        float[] b = ends;
        for (int i = 0; i < n; i++) {
            if (seconds >= a[i] && seconds < b[i]) {
                return true;
            }
        }
        return false;
    }

    public static int windows() {
        return count;
    }
}
