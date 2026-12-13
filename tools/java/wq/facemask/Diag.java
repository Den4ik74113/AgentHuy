package wq.facemask;

import android.util.Log;

import java.util.concurrent.ConcurrentLinkedQueue;

/**
 * Small queue that forwards helper-thread diagnostics to the Python plugin
 * log.  Logcat is not visible in the plugin log, so the preview and encoder
 * helpers leave short messages here and the plugin drains them at send time.
 */
public final class Diag {

    private static final String TAG = "facemask";
    private static final int LIMIT = 300;
    private static final ConcurrentLinkedQueue<String> QUEUE =
            new ConcurrentLinkedQueue<String>();
    private static volatile int count;

    private Diag() {
    }

    public static void log(String line) {
        if (line == null || line.length() == 0) {
            return;
        }
        try {
            QUEUE.offer(line);
            if (count++ >= LIMIT) {
                if (QUEUE.poll() != null) {
                    count--;
                }
            }
        } catch (Throwable ignored) {
        }
        try {
            Log.i(TAG, line);
        } catch (Throwable ignored) {
        }
    }

    public static String poll() {
        String line = QUEUE.poll();
        if (line != null && count > 0) {
            count--;
        }
        return line;
    }
}
