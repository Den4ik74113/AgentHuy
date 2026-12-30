package wq.switchcut;

/** YUV <-> ARGB helpers for the trim-only pipeline (same math as facemask). */
public final class YuvUtil {

    private YuvUtil() {
    }

    private static int clamp(int v) {
        if (v < 0) return 0;
        if (v > 255) return 255;
        return v;
    }

    /** Rotates an ARGB frame clockwise by 90/180/270 degrees. */
    public static int[] rotate(int[] argb, int w, int h, int rotation) {
        int r = ((rotation % 360) + 360) % 360;
        if (r == 0) return argb;
        int[] out = new int[argb.length];
        if (r == 180) {
            for (int i = 0; i < argb.length; i++) {
                out[argb.length - 1 - i] = argb[i];
            }
            return out;
        }
        for (int y = 0; y < h; y++) {
            for (int x = 0; x < w; x++) {
                int dst;
                if (r == 90) {
                    dst = x * h + (h - 1 - y);
                } else {
                    dst = (w - 1 - x) * h + y;
                }
                out[dst] = argb[y * w + x];
            }
        }
        return out;
    }

    /** Converts I420 planes to packed ARGB, respecting plane strides. */
    public static void yuv420ToArgb(byte[] y, int yRow, int yPixel,
                                    byte[] u, int uRow, int uPixel,
                                    byte[] v, int vRow, int vPixel,
                                    int w, int h, int[] out) {
        for (int row = 0; row < h; row++) {
            for (int col = 0; col < w; col++) {
                int yy = (y[row * yRow + col * yPixel] & 0xff) - 16;
                int uu = (u[(row >> 1) * uRow + (col >> 1) * uPixel] & 0xff) - 128;
                int vv = (v[(row >> 1) * vRow + (col >> 1) * vPixel] & 0xff) - 128;
                if (yy < 0) yy = 0;
                int r = (yy * 1192 + vv * 1634) >> 10;
                int g = (yy * 1192 - vv * 833 - uu * 400) >> 10;
                int b = (yy * 1192 + uu * 2066) >> 10;
                out[row * w + col] = 0xff000000
                        | (clamp(r) << 16) | (clamp(g) << 8) | clamp(b);
            }
        }
    }

    /** Converts packed ARGB to tightly packed I420. */
    public static void argbToI420(int[] argb, int w, int h,
                                  byte[] yOut, byte[] uOut, byte[] vOut) {
        int halfW = w >> 1;
        for (int row = 0; row < h; row++) {
            for (int col = 0; col < w; col++) {
                int c = argb[row * w + col];
                int r = (c >> 16) & 0xff;
                int g = (c >> 8) & 0xff;
                int b = c & 0xff;
                int yy = ((r * 66 + g * 129 + b * 25 + 128) >> 8) + 16;
                yOut[row * w + col] = (byte) clamp(yy);
            }
        }
        for (int row = 0; row < h; row += 2) {
            for (int col = 0; col < w; col += 2) {
                int r = 0;
                int g = 0;
                int b = 0;
                for (int k = 0; k < 4; k++) {
                    int c = argb[(row + (k >> 1)) * w + col + (k & 1)];
                    r += (c >> 16) & 0xff;
                    g += (c >> 8) & 0xff;
                    b += c & 0xff;
                }
                r >>= 2;
                g >>= 2;
                b >>= 2;
                int dst = (row >> 1) * halfW + (col >> 1);
                int uu = (((-38 * r - 74 * g + 112 * b + 128) >> 8) + 128);
                int vv = (((112 * r - 94 * g - 18 * b + 128) >> 8) + 128);
                uOut[dst] = (byte) clamp(uu);
                vOut[dst] = (byte) clamp(vv);
            }
        }
    }
}
