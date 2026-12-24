package wq.facemask;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.os.SystemClock;
import android.view.View;

import java.util.ArrayList;
import java.util.List;
import java.util.Random;

/**
 * Small Fruit Ninja test game drawn over the live camera preview.
 *
 * <p>Hands are sliced with the five fingertips published by
 * {@link GestureTracker} through {@link TrackSignals}.  The game runs on a
 * cheap 30 FPS UI timer and only exists in the preview: it never touches the
 * camera session, recording or the encoder.  Points are normalized to the
 * sampled square (0..1) and mapped into the centered square of this view.</p>
 */
public final class FruitNinjaView extends View {

    private static final long TICK_MS = 33L;
    private static final long HAND_TTL_MS = 700L;
    private static final long TRAIL_MS = 320L;
    private static final int TRAIL_POINTS = 6;
    private static final int[] FINGERTIPS = {4, 8, 12, 16, 20};
    private static final int[] FRUIT_COLORS = {
            0xFFE53935, 0xFFFF9800, 0xFF43A047, 0xFFFDD835, 0xFF8E24AA
    };

    private final Paint fruitPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint detailPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint bladePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint textPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint shadowPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint particlePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Random random = new Random();

    private final List<Fruit> fruits = new ArrayList<Fruit>();
    private final List<Particle> particles = new ArrayList<Particle>();

    private final float[] trailX = new float[FINGERTIPS.length * TRAIL_POINTS];
    private final float[] trailY = new float[FINGERTIPS.length * TRAIL_POINTS];
    private final long[] trailT = new long[FINGERTIPS.length * TRAIL_POINTS];
    private final int[] trailCount = new int[FINGERTIPS.length];
    private final float[] prevX = new float[FINGERTIPS.length];
    private final float[] prevY = new float[FINGERTIPS.length];
    private final boolean[] hasPrev = new boolean[FINGERTIPS.length];

    private final Runnable tickRunnable = new Runnable() {
        @Override
        public void run() {
            tick();
        }
    };

    private boolean active;
    private boolean attached;
    private boolean looping;
    private long lastTickMs;
    private long lastHandSeenMs;
    private float spawnCooldown;
    private int score;

    public FruitNinjaView(Context context) {
        super(context);
        setClickable(false);
        setFocusable(false);
        setBackgroundColor(0x00000000);
        bladePaint.setStyle(Paint.Style.STROKE);
        bladePaint.setStrokeCap(Paint.Cap.ROUND);
        bladePaint.setStrokeJoin(Paint.Join.ROUND);
        detailPaint.setColor(0x66FFFFFF);
        shadowPaint.setColor(0xAA000000);
        textPaint.setColor(0xFFFFFFFF);
        textPaint.setFakeBoldText(true);
        particlePaint.setStyle(Paint.Style.FILL);
    }

    /** Starts or pauses the game; always called on the UI thread. */
    public void setActive(boolean on) {
        if (active == on) {
            if (on && attached) {
                startLoop();
            }
            return;
        }
        active = on;
        stopLoop();
        if (on) {
            resetGame();
            setVisibility(VISIBLE);
            startLoop();
        } else {
            resetHand();
            setVisibility(GONE);
        }
    }

    @Override
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        attached = true;
        if (active) {
            startLoop();
        }
    }

    @Override
    protected void onDetachedFromWindow() {
        attached = false;
        stopLoop();
        super.onDetachedFromWindow();
    }

    private void resetGame() {
        fruits.clear();
        particles.clear();
        score = 0;
        spawnCooldown = 0.25f;
        lastHandSeenMs = 0L;
        lastTickMs = 0L;
        resetHand();
    }

    private void resetHand() {
        for (int i = 0; i < FINGERTIPS.length; i++) {
            hasPrev[i] = false;
            trailCount[i] = 0;
        }
    }

    private void startLoop() {
        if (!attached || !active || looping) {
            return;
        }
        looping = true;
        lastTickMs = SystemClock.uptimeMillis();
        postDelayed(tickRunnable, TICK_MS);
    }

    private void stopLoop() {
        looping = false;
        removeCallbacks(tickRunnable);
    }

    private void tick() {
        if (!active || !attached) {
            looping = false;
            return;
        }
        long now = SystemClock.uptimeMillis();
        long elapsed = lastTickMs == 0L ? TICK_MS : now - lastTickMs;
        lastTickMs = now;
        float dt = Math.max(0.001f, Math.min(0.06f, elapsed / 1000f));
        update(dt, now);
        invalidate();
        postDelayed(tickRunnable, TICK_MS);
    }

    private void update(float dt, long now) {
        readHands(now);
        spawnCooldown -= dt;
        if (spawnCooldown <= 0f && fruits.size() < 5) {
            spawnFruit();
            spawnCooldown = 0.65f + random.nextFloat() * 0.55f;
        }
        for (int i = fruits.size() - 1; i >= 0; i--) {
            Fruit fruit = fruits.get(i);
            fruit.vy += 1.15f * dt;
            fruit.x += fruit.vx * dt;
            fruit.y += fruit.vy * dt;
            if (fruit.x < fruit.r) {
                fruit.x = fruit.r;
                fruit.vx = Math.abs(fruit.vx);
            } else if (fruit.x > 1f - fruit.r) {
                fruit.x = 1f - fruit.r;
                fruit.vx = -Math.abs(fruit.vx);
            }
            if (fruit.y > 1.25f && fruit.vy > 0f) {
                fruits.remove(i);
            }
        }
        for (int i = particles.size() - 1; i >= 0; i--) {
            Particle p = particles.get(i);
            p.life -= dt;
            if (p.life <= 0f) {
                particles.remove(i);
                continue;
            }
            p.vy += 1.6f * dt;
            p.x += p.vx * dt;
            p.y += p.vy * dt;
        }
    }

    private void readHands(long now) {
        float[] points = TrackSignals.handLandmarks();
        long stamp = TrackSignals.handStampMs();
        if (points == null || points.length < 42 || stamp == 0L
                || now - stamp > HAND_TTL_MS) {
            resetHand();
            return;
        }
        lastHandSeenMs = now;
        for (int f = 0; f < FINGERTIPS.length; f++) {
            int idx = FINGERTIPS[f] * 2;
            float cx = points[idx];
            float cy = points[idx + 1];
            if (hasPrev[f]) {
                sliceAlong(prevX[f], prevY[f], cx, cy);
            }
            hasPrev[f] = true;
            prevX[f] = cx;
            prevY[f] = cy;
            addTrailPoint(f, cx, cy, now);
        }
        pruneTrails(now);
    }

    private void addTrailPoint(int finger, float x, float y, long now) {
        int base = finger * TRAIL_POINTS;
        for (int k = TRAIL_POINTS - 1; k > 0; k--) {
            trailX[base + k] = trailX[base + k - 1];
            trailY[base + k] = trailY[base + k - 1];
            trailT[base + k] = trailT[base + k - 1];
        }
        trailX[base] = x;
        trailY[base] = y;
        trailT[base] = now;
        if (trailCount[finger] < TRAIL_POINTS) {
            trailCount[finger]++;
        }
    }

    private void pruneTrails(long now) {
        for (int f = 0; f < FINGERTIPS.length; f++) {
            int base = f * TRAIL_POINTS;
            int kept = 0;
            while (kept < trailCount[f]) {
                if (now - trailT[base + kept] <= TRAIL_MS) {
                    break;
                }
                kept++;
            }
            if (kept > 0) {
                int left = trailCount[f] - kept;
                for (int k = 0; k < left; k++) {
                    trailX[base + k] = trailX[base + k + kept];
                    trailY[base + k] = trailY[base + k + kept];
                    trailT[base + k] = trailT[base + k + kept];
                }
                trailCount[f] = left;
            }
        }
    }

    private void sliceAlong(float x1, float y1, float x2, float y2) {
        for (int i = fruits.size() - 1; i >= 0; i--) {
            Fruit fruit = fruits.get(i);
            if (segmentHitsCircle(x1, y1, x2, y2, fruit.x, fruit.y,
                    fruit.r + 0.012f)) {
                fruits.remove(i);
                score++;
                spawnJuice(fruit);
            }
        }
    }

    private static boolean segmentHitsCircle(float x1, float y1, float x2,
                                             float y2, float cx, float cy,
                                             float radius) {
        float dx = x2 - x1;
        float dy = y2 - y1;
        float len2 = dx * dx + dy * dy;
        float t = 0f;
        if (len2 > 0.0000001f) {
            t = ((cx - x1) * dx + (cy - y1) * dy) / len2;
            if (t < 0f) {
                t = 0f;
            } else if (t > 1f) {
                t = 1f;
            }
        }
        float px = x1 + dx * t - cx;
        float py = y1 + dy * t - cy;
        return px * px + py * py <= radius * radius;
    }

    private void spawnFruit() {
        Fruit fruit = new Fruit();
        fruit.r = 0.055f + random.nextFloat() * 0.022f;
        fruit.x = 0.18f + random.nextFloat() * 0.64f;
        fruit.y = 1.08f;
        fruit.vx = (random.nextFloat() - 0.5f) * 0.28f;
        fruit.vy = -(0.95f + random.nextFloat() * 0.35f);
        fruit.color = FRUIT_COLORS[random.nextInt(FRUIT_COLORS.length)];
        fruits.add(fruit);
    }

    private void spawnJuice(Fruit fruit) {
        int count = 10;
        for (int i = 0; i < count; i++) {
            Particle p = new Particle();
            double angle = random.nextFloat() * 6.2831853f;
            float speed = 0.25f + random.nextFloat() * 0.6f;
            p.x = fruit.x;
            p.y = fruit.y;
            p.vx = (float) Math.cos(angle) * speed;
            p.vy = (float) Math.sin(angle) * speed - 0.25f;
            p.life = 0.3f + random.nextFloat() * 0.35f;
            p.maxLife = p.life;
            p.radius = 0.008f + random.nextFloat() * 0.012f;
            p.color = fruit.color;
            particles.add(p);
        }
    }

    @Override
    protected void onDraw(Canvas canvas) {
        int w = getWidth();
        int h = getHeight();
        if (w <= 0 || h <= 0) {
            return;
        }
        float side = Math.min(w, h);
        float ox = (w - side) / 2f;
        float oy = (h - side) / 2f;
        float density = getResources().getDisplayMetrics().density;
        if (density <= 0f) {
            density = 1f;
        }

        bladePaint.setStrokeWidth(Math.max(3f * density, side * 0.012f));
        for (int f = 0; f < FINGERTIPS.length; f++) {
            int base = f * TRAIL_POINTS;
            int count = trailCount[f];
            for (int k = count - 2; k >= 0; k--) {
                long age = SystemClock.uptimeMillis() - trailT[base + k + 1];
                if (age > TRAIL_MS) {
                    continue;
                }
                int alpha = (int) (225f * (1f - age / (float) TRAIL_MS));
                if (alpha < 24) {
                    alpha = 24;
                }
                bladePaint.setColor((alpha << 24) | 0x00FFFFFF);
                canvas.drawLine(ox + trailX[base + k + 1] * side,
                        oy + trailY[base + k + 1] * side,
                        ox + trailX[base + k] * side,
                        oy + trailY[base + k] * side, bladePaint);
            }
        }

        for (int i = 0; i < particles.size(); i++) {
            Particle p = particles.get(i);
            int alpha = (int) (255f * (p.life / p.maxLife));
            if (alpha < 0) {
                alpha = 0;
            } else if (alpha > 255) {
                alpha = 255;
            }
            particlePaint.setColor((alpha << 24) | (p.color & 0x00FFFFFF));
            canvas.drawCircle(ox + p.x * side, oy + p.y * side,
                    p.radius * side, particlePaint);
        }

        for (int i = 0; i < fruits.size(); i++) {
            Fruit fruit = fruits.get(i);
            float cx = ox + fruit.x * side;
            float cy = oy + fruit.y * side;
            float radius = fruit.r * side;
            fruitPaint.setColor(fruit.color);
            canvas.drawCircle(cx, cy, radius, fruitPaint);
            detailPaint.setColor(0x55555555);
            canvas.drawCircle(cx + radius * 0.35f, cy + radius * 0.35f,
                    radius * 0.45f, detailPaint);
            detailPaint.setColor(0x66FFFFFF);
            canvas.drawCircle(cx - radius * 0.32f, cy - radius * 0.34f,
                    radius * 0.26f, detailPaint);
        }

        float textSize = Math.max(12f * density, side * 0.048f);
        textPaint.setTextSize(textSize);
        shadowPaint.setTextSize(textSize);
        shadowPaint.setFakeBoldText(true);
        textPaint.setTextAlign(Paint.Align.RIGHT);
        shadowPaint.setTextAlign(Paint.Align.RIGHT);
        String scoreText = "Счёт: " + score;
        float textX = ox + side * 0.95f;
        float textY = oy + side * 0.09f;
        canvas.drawText(scoreText, textX + 1.5f * density,
                textY + 1.5f * density, shadowPaint);
        canvas.drawText(scoreText, textX, textY, textPaint);

        if (lastHandSeenMs == 0L) {
            String hint = "Режьте фрукты пальцами";
            String error = TrackSignals.gestureError();
            if (error != null && error.length() > 0) {
                hint = error.length() <= 34 ? error : "Трекер рук недоступен";
            }
            float hintSize = Math.max(10f * density, side * 0.034f);
            textPaint.setTextSize(hintSize);
            shadowPaint.setTextSize(hintSize);
            textPaint.setTextAlign(Paint.Align.CENTER);
            shadowPaint.setTextAlign(Paint.Align.CENTER);
            float hintX = ox + side * 0.5f;
            float hintY = oy + side * 0.94f;
            canvas.drawText(hint, hintX, hintY + 1.5f * density, shadowPaint);
            canvas.drawText(hint, hintX, hintY, textPaint);
        }
    }

    private static final class Fruit {
        float x;
        float y;
        float vx;
        float vy;
        float r;
        int color;
    }

    private static final class Particle {
        float x;
        float y;
        float vx;
        float vy;
        float radius;
        float life;
        float maxLife;
        int color;
    }
}
