package wq.facemask;

/**
 * Timestamped mask changes for post-processing.
 *
 * <p>With the mask removed from the recorded file, a circle that used several
 * masks is rendered on send.  A single final config would collapse the whole
 * video to the last mask, so Python records {@code start=config} lines and
 * {@link #apply(MaskEngine, float)} swaps the engine config when the decoded
 * frame reaches the next change.  Only the mask settings are replaced; the
 * face tracker and its MediaPipe session stay alive.</p>
 *
 * <p>{@link #configure(String)} runs once before the native pipeline starts;
 * {@link #apply(MaskEngine, float)} runs on the decoding thread for every
 * frame and is a cheap no-op when the timeline has at most one mask.</p>
 */
public final class MaskTimeline {

    private static volatile float[] starts = new float[0];
    private static volatile String[] configs = new String[0];
    private static volatile int count;

    /** Current entry; the pipeline starts with entry zero already applied. */
    private static int index;
    /** Throttles retries and diagnostics when the next config is rejected. */
    private static boolean retryPending;
    private static long lastFailAt;

    private MaskTimeline() {
    }

    /** Parses {@code "0.000=mask=cat;...\n2.500=mask=glasses;..."}. */
    public static synchronized void configure(String spec) {
        starts = new float[0];
        configs = new String[0];
        count = 0;
        index = 0;
        retryPending = false;
        lastFailAt = 0L;
        if (spec == null || spec.trim().length() == 0) {
            return;
        }
        String[] lines = spec.split("\n");
        float[] startBuf = new float[lines.length];
        String[] configBuf = new String[lines.length];
        int n = 0;
        for (String line : lines) {
            if (line == null) {
                continue;
            }
            String item = line.trim();
            int sep = item.indexOf('=');
            if (sep <= 0 || sep >= item.length() - 1) {
                continue;
            }
            try {
                float at = Float.parseFloat(item.substring(0, sep).trim());
                String cfg = item.substring(sep + 1);
                if (at < 0f || cfg.length() == 0) {
                    continue;
                }
                startBuf[n] = at;
                configBuf[n] = cfg;
                n++;
            } catch (Throwable ignored) {
            }
        }
        if (n == 0) {
            return;
        }
        // Python emits the entries in order; sorting here keeps a malformed
        // or manually built spec from applying a mask too early.
        for (int i = 1; i < n; i++) {
            float at = startBuf[i];
            String cfg = configBuf[i];
            int j = i - 1;
            while (j >= 0 && startBuf[j] > at) {
                startBuf[j + 1] = startBuf[j];
                configBuf[j + 1] = configBuf[j];
                j--;
            }
            startBuf[j + 1] = at;
            configBuf[j + 1] = cfg;
        }
        starts = startBuf;
        configs = configBuf;
        count = n;
    }

    /** Applies the mask that belongs to the given video time. */
    public static void apply(MaskEngine engine, float seconds) {
        int n = count;
        if (engine == null || n <= 1) {
            return;
        }
        float[] at = starts;
        int current = index;
        int next = current;
        while (next + 1 < n && seconds >= at[next + 1]) {
            next++;
        }
        if (next == current) {
            return;
        }
        long now = System.nanoTime();
        if (retryPending && now - lastFailAt < 1000000000L) {
            return;
        }
        boolean applied = false;
        Throwable error = null;
        try {
            Config cfg = Config.parse(configs[next]);
            applied = cfg != null && engine.applyConfig(cfg);
        } catch (Throwable t) {
            error = t;
        }
        if (applied) {
            index = next;
            retryPending = false;
            return;
        }
        // Keep the previous entry active so the next frame retries the same
        // switch instead of treating it as applied and freezing the old mask.
        retryPending = true;
        lastFailAt = now;
        Diag.log(error != null ? "mask timeline: " + error
                : "mask timeline: apply failed at " + at[next]);
    }

    /** Drops the timeline after a video run. */
    public static synchronized void clear() {
        starts = new float[0];
        configs = new String[0];
        count = 0;
        index = 0;
        retryPending = false;
        lastFailAt = 0L;
    }
}
