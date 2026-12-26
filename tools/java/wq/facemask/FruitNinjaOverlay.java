package wq.facemask;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.os.SystemClock;

import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

/**
 * Records and replays the Fruit Ninja test game.
 *
 * <p>The live game is drawn by {@link FruitNinjaView} and has no way to touch
 * the encoded circle.  When a circle is being recorded the view forwards each
 * tick here as a compact {@code "score;hint;fruits;particles;trail"} string
 * stamped with the video time (pause intervals excluded).  On send, Python
 * passes the scaled timeline to {@link #configure(String)} and
 * {@code VideoPipeline} calls {@link #apply(int[], int, int, float)} after the
 * mask engine has processed each decoded frame.  The last state at or before
 * the frame time is drawn on the ARGB frame so the sent circle shows the game
 * exactly as it was on screen, without a second video encoder.</p>
 *
 * <p>Like {@link MaskTimeline}, the playback half has no Android dependency
 * until {@link #apply} runs and is safe to drop into the prebuilt dex.</p>
 */
public final class FruitNinjaOverlay {

    private static final float TRAIL_MS = 320f;
    private static final int MAX_FRUITS = 8;
    private static final int MAX_PARTICLES = 128;
    private static final int MAX_TRAIL = 16;

    private static final Object REC_LOCK = new Object();
    private static final List<String> events = new ArrayList<String>();
    private static volatile boolean recording;
    private static boolean paused;
    private static long recordingStartMs;
    private static long pausedTotalMs;
    private static long pauseStartMs;
    private static boolean lastWasOff;

    private static volatile float[] starts = new float[0];
    private static volatile String[] states = new String[0];
    private static volatile int count;
    private static volatile boolean drawable;

    private static String cachedRaw;
    private static GameState cachedGame;

    private static Bitmap scratch;
    private static Canvas scratchCanvas;
    private static final Paint fillPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final Paint bladePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final Paint textPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final Paint shadowPaint = new Paint(Paint.ANTI_ALIAS_FLAG);

    static {
        bladePaint.setStyle(Paint.Style.STROKE);
        bladePaint.setStrokeCap(Paint.Cap.ROUND);
        bladePaint.setStrokeJoin(Paint.Join.ROUND);
        textPaint.setColor(0xFFFFFFFF);
        textPaint.setFakeBoldText(true);
        shadowPaint.setColor(0xAA000000);
        shadowPaint.setFakeBoldText(true);
        fillPaint.setStyle(Paint.Style.FILL);
    }

    private FruitNinjaOverlay() {
    }

    // ------------------------------------------------------------------
    // Recorder (called by FruitNinjaView on the UI thread).
    // ------------------------------------------------------------------

    /** Starts a fresh timeline; called when a new circle starts recording. */
    public static void startRecording() {
        synchronized (REC_LOCK) {
            events.clear();
            recording = true;
            paused = false;
            recordingStartMs = SystemClock.uptimeMillis();
            pausedTotalMs = 0L;
            pauseStartMs = 0L;
            lastWasOff = false;
        }
    }

    /** Freezes timeline time while the circle recording is paused. */
    public static void setPaused(boolean value) {
        synchronized (REC_LOCK) {
            if (!recording || paused == value) {
                return;
            }
            long now = SystemClock.uptimeMillis();
            if (value) {
                paused = true;
                pauseStartMs = now;
            } else {
                if (now > pauseStartMs) {
                    pausedTotalMs += now - pauseStartMs;
                }
                paused = false;
                pauseStartMs = 0L;
            }
        }
    }

    /**
     * Stops recording and returns the {@code "0.000=state\n..."} timeline, or
     * an empty string when nothing was captured.  Safe to call repeatedly.
     */
    public static String finishRecording() {
        synchronized (REC_LOCK) {
            if (!recording) {
                return "";
            }
            recording = false;
            paused = false;
            pauseStartMs = 0L;
            if (events.isEmpty()) {
                events.clear();
                lastWasOff = false;
                return "";
            }
            StringBuilder sb = new StringBuilder(events.size() * 96);
            for (int i = 0; i < events.size(); i++) {
                if (i > 0) {
                    sb.append('\n');
                }
                sb.append(events.get(i));
            }
            events.clear();
            lastWasOff = false;
            return sb.toString();
        }
    }

    public static boolean isRecording() {
        return recording;
    }

    /** Appends one game tick; ignored when not recording, paused or empty. */
    public static void recordState(String state) {
        if (state == null || state.length() == 0) {
            return;
        }
        synchronized (REC_LOCK) {
            if (!recording || paused) {
                return;
            }
            appendState(state, false);
        }
    }

    /** Stops drawing the game in the replayed video from this moment on. */
    public static void recordOff() {
        synchronized (REC_LOCK) {
            if (!recording) {
                return;
            }
            appendState("-", true);
        }
    }

    /** Must be called with REC_LOCK held. */
    private static void appendState(String state, boolean off) {
        if (off && lastWasOff) {
            return;
        }
        // While paused the video clock is frozen at the pause start (the
        // current pause is not in pausedTotalMs yet).
        long now = paused ? pauseStartMs : SystemClock.uptimeMillis();
        long elapsed = now - recordingStartMs - pausedTotalMs;
        if (elapsed < 0L) {
            elapsed = 0L;
        }
        long sec = elapsed / 1000L;
        long frac = elapsed % 1000L;
        String line = String.format(Locale.US, "%d.%03d=%s", sec, frac, state);
        events.add(line);
        lastWasOff = off;
    }

    // ------------------------------------------------------------------
    // Playback (configured by Python, called by VideoPipeline).
    // ------------------------------------------------------------------

    /** Parses {@code "0.000=state\n1.250=-"}; {@code "-"} clears the game. */
    public static synchronized void configure(String spec) {
        starts = new float[0];
        states = new String[0];
        count = 0;
        drawable = false;
        cachedRaw = null;
        cachedGame = null;
        if (spec == null || spec.trim().length() == 0) {
            return;
        }
        String[] lines = spec.split("\n");
        float[] startBuf = new float[lines.length];
        String[] stateBuf = new String[lines.length];
        int n = 0;
        boolean anyDraw = false;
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
                String state = item.substring(sep + 1);
                if (at < 0f || state.length() == 0) {
                    continue;
                }
                startBuf[n] = at;
                stateBuf[n] = state;
                if (!"-".equals(state)) {
                    anyDraw = true;
                }
                n++;
            } catch (Throwable ignored) {
            }
        }
        if (n == 0) {
            return;
        }
        // Stable insertion sort keeps equal timestamps in emission order so
        // the last event at a timestamp (e.g. a resumed game after "-") wins.
        for (int i = 1; i < n; i++) {
            float at = startBuf[i];
            String state = stateBuf[i];
            int j = i - 1;
            while (j >= 0 && startBuf[j] > at) {
                startBuf[j + 1] = startBuf[j];
                stateBuf[j + 1] = stateBuf[j];
                j--;
            }
            startBuf[j + 1] = at;
            stateBuf[j + 1] = state;
        }
        starts = startBuf;
        states = stateBuf;
        drawable = anyDraw;
        count = n;
    }

    public static synchronized void clear() {
        starts = new float[0];
        states = new String[0];
        count = 0;
        drawable = false;
        cachedRaw = null;
        cachedGame = null;
    }

    /** True when the pipeline must use the ARGB path to draw the game. */
    public static boolean active() {
        return count > 0 && drawable;
    }

    /**
     * Draws the game state for {@code seconds} onto a decoded ARGB frame.
     * Called from the VideoPipeline decoding thread; never throws.
     */
    public static synchronized void apply(int[] pixels, int w, int h,
                                          float seconds) {
        try {
            int n = count;
            if (pixels == null || w <= 0 || h <= 0 || n <= 0
                    || pixels.length < w * h) {
                return;
            }
            float[] at = starts;
            String[] rawStates = states;
            // Upper bound: last event with start <= seconds, so duplicate
            // timestamps resolve to the newest emission.
            int lo = 0;
            int hi = n - 1;
            int idx = -1;
            while (lo <= hi) {
                int mid = (lo + hi) >>> 1;
                if (at[mid] <= seconds) {
                    idx = mid;
                    lo = mid + 1;
                } else {
                    hi = mid - 1;
                }
            }
            if (idx < 0) {
                return;
            }
            String raw = rawStates[idx];
            if (raw == null || "-".equals(raw)) {
                return;
            }
            GameState game;
            if (raw == cachedRaw && cachedGame != null) {
                game = cachedGame;
            } else {
                game = parseState(raw);
                cachedRaw = raw;
                cachedGame = game;
            }
            if (game == null) {
                return;
            }
            render(pixels, w, h, game);
        } catch (Throwable t) {
            Diag.log("fruit ninja overlay: " + t);
        }
    }

    private static void render(int[] pixels, int w, int h, GameState game) {
        if (scratch == null || scratch.getWidth() != w
                || scratch.getHeight() != h) {
            scratch = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888);
            scratchCanvas = new Canvas(scratch);
        }
        scratch.setPixels(pixels, 0, w, 0, 0, w, h);
        Canvas canvas = scratchCanvas;
        float side = Math.min(w, h);
        float ox = (w - side) / 2f;
        float oy = (h - side) / 2f;

        bladePaint.setStrokeWidth(Math.max(3f, side * 0.012f));
        int tn = game.trailCount;
        for (int k = tn - 2; k >= 0; k--) {
            int age = game.ta[k + 1];
            if (age > TRAIL_MS) {
                continue;
            }
            int alpha = (int) (225f * (1f - age / TRAIL_MS));
            if (alpha < 24) {
                alpha = 24;
            }
            bladePaint.setColor((alpha << 24) | 0x00FFFFFF);
            canvas.drawLine(ox + game.tx[k + 1] * side,
                    oy + game.ty[k + 1] * side,
                    ox + game.tx[k] * side,
                    oy + game.ty[k] * side, bladePaint);
        }

        for (int i = 0; i < game.particleCount; i++) {
            int life = game.pl[i];
            if (life < 0) {
                life = 0;
            } else if (life > 1000) {
                life = 1000;
            }
            int alpha = (int) (255f * (life / 1000f));
            fillPaint.setColor((alpha << 24)
                    | (color(game.pc[i]) & 0x00FFFFFF));
            canvas.drawCircle(ox + game.px[i] * side,
                    oy + game.py[i] * side,
                    game.pr[i] * side, fillPaint);
        }

        for (int i = 0; i < game.fruitCount; i++) {
            float cx = ox + game.fx[i] * side;
            float cy = oy + game.fy[i] * side;
            float radius = game.fr[i] * side;
            fillPaint.setColor(color(game.fc[i]));
            canvas.drawCircle(cx, cy, radius, fillPaint);
            fillPaint.setColor(0x55555555);
            canvas.drawCircle(cx + radius * 0.35f, cy + radius * 0.35f,
                    radius * 0.45f, fillPaint);
            fillPaint.setColor(0x66FFFFFF);
            canvas.drawCircle(cx - radius * 0.32f, cy - radius * 0.34f,
                    radius * 0.26f, fillPaint);
        }

        float textSize = Math.max(12f, side * 0.048f);
        textPaint.setTextSize(textSize);
        shadowPaint.setTextSize(textSize);
        textPaint.setTextAlign(Paint.Align.RIGHT);
        shadowPaint.setTextAlign(Paint.Align.RIGHT);
        String scoreText = "Счёт: " + game.score;
        float textX = ox + side * 0.95f;
        float textY = oy + side * 0.09f;
        float shadowOffset = side * 0.005f;
        canvas.drawText(scoreText, textX + shadowOffset,
                textY + shadowOffset, shadowPaint);
        canvas.drawText(scoreText, textX, textY, textPaint);

        if (game.hint != 0) {
            String hint = "Режьте фрукты пальцами";
            if (game.hint == 2) {
                String error = TrackSignals.gestureError();
                if (error != null && error.length() > 0) {
                    hint = error.length() <= 34 ? error
                            : "Трекер рук недоступен";
                } else {
                    hint = "Трекер рук недоступен";
                }
            }
            float hintSize = Math.max(10f, side * 0.034f);
            textPaint.setTextSize(hintSize);
            shadowPaint.setTextSize(hintSize);
            textPaint.setTextAlign(Paint.Align.CENTER);
            shadowPaint.setTextAlign(Paint.Align.CENTER);
            float hintX = ox + side * 0.5f;
            float hintY = oy + side * 0.94f;
            canvas.drawText(hint, hintX, hintY + shadowOffset, shadowPaint);
            canvas.drawText(hint, hintX, hintY, textPaint);
        }

        scratch.getPixels(pixels, 0, w, 0, 0, w, h);
    }

    private static int color(int index) {
        int[] palette = FruitNinjaView.FRUIT_COLORS;
        if (index >= 0 && index < palette.length) {
            return palette[index];
        }
        return palette[0];
    }

    private static final class GameState {
        int score;
        int hint;
        int fruitCount;
        final float[] fx = new float[MAX_FRUITS];
        final float[] fy = new float[MAX_FRUITS];
        final float[] fr = new float[MAX_FRUITS];
        final int[] fc = new int[MAX_FRUITS];
        int particleCount;
        final float[] px = new float[MAX_PARTICLES];
        final float[] py = new float[MAX_PARTICLES];
        final float[] pr = new float[MAX_PARTICLES];
        final int[] pl = new int[MAX_PARTICLES];
        final int[] pc = new int[MAX_PARTICLES];
        int trailCount;
        final float[] tx = new float[MAX_TRAIL];
        final float[] ty = new float[MAX_TRAIL];
        final int[] ta = new int[MAX_TRAIL];
    }

    private static GameState parseState(String raw) {
        int s1 = raw.indexOf(';');
        if (s1 < 0) {
            return null;
        }
        int s2 = raw.indexOf(';', s1 + 1);
        if (s2 < 0) {
            return null;
        }
        int s3 = raw.indexOf(';', s2 + 1);
        if (s3 < 0) {
            return null;
        }
        int s4 = raw.indexOf(';', s3 + 1);
        if (s4 < 0) {
            return null;
        }
        GameState g = new GameState();
        int[] pos = {0};
        g.score = readToken(raw, pos, s1, 0);
        pos[0] = s1 + 1;
        g.hint = readToken(raw, pos, s2, 0);

        int end = s3;
        pos[0] = s2 + 1;
        int declared = readToken(raw, pos, end, 0);
        for (int i = 0; i < declared && pos[0] < end; i++) {
            int x = readToken(raw, pos, end, 0);
            int y = readToken(raw, pos, end, 0);
            int r = readToken(raw, pos, end, 0);
            int c = readToken(raw, pos, end, 0);
            if (g.fruitCount < MAX_FRUITS) {
                int k = g.fruitCount++;
                g.fx[k] = x / 1000f;
                g.fy[k] = y / 1000f;
                g.fr[k] = r / 1000f;
                g.fc[k] = c;
            }
        }

        end = s4;
        pos[0] = s3 + 1;
        declared = readToken(raw, pos, end, 0);
        for (int i = 0; i < declared && pos[0] < end; i++) {
            int x = readToken(raw, pos, end, 0);
            int y = readToken(raw, pos, end, 0);
            int r = readToken(raw, pos, end, 0);
            int life = readToken(raw, pos, end, 0);
            int c = readToken(raw, pos, end, 0);
            if (g.particleCount < MAX_PARTICLES) {
                int k = g.particleCount++;
                g.px[k] = x / 1000f;
                g.py[k] = y / 1000f;
                g.pr[k] = r / 1000f;
                g.pl[k] = life;
                g.pc[k] = c;
            }
        }

        end = raw.length();
        pos[0] = s4 + 1;
        declared = readToken(raw, pos, end, 0);
        for (int i = 0; i < declared && pos[0] < end; i++) {
            int x = readToken(raw, pos, end, 0);
            int y = readToken(raw, pos, end, 0);
            int age = readToken(raw, pos, end, 0);
            if (g.trailCount < MAX_TRAIL) {
                int k = g.trailCount++;
                g.tx[k] = x / 1000f;
                g.ty[k] = y / 1000f;
                g.ta[k] = age;
            }
        }
        return g;
    }

    /** Reads one comma-separated integer and leaves pos at its separator. */
    private static int readToken(String s, int[] pos, int end, int def) {
        int p = pos[0];
        while (p < end && (s.charAt(p) == ',' || s.charAt(p) == ' ')) {
            p++;
        }
        int sign = 1;
        if (p < end && s.charAt(p) == '-') {
            sign = -1;
            p++;
        }
        int val = 0;
        int digits = 0;
        while (p < end) {
            char c = s.charAt(p);
            if (c < '0' || c > '9') {
                break;
            }
            val = val * 10 + (c - '0');
            digits++;
            p++;
        }
        if (digits == 0) {
            pos[0] = p;
            return def;
        }
        pos[0] = p;
        return val * sign;
    }
}
