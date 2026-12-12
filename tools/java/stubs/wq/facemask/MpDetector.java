package wq.facemask;

import java.nio.ByteBuffer;

/** Compile-time view of the packaged MediaPipe landmark backend. */
final class MpDetector implements FaceBackend {
    public void close() { }

    public Result detect(int[] rgba, int width, int height, float timestamp) {
        return null;
    }

    public Result detectBuffer(ByteBuffer buffer, int srcWidth, int srcHeight,
                               int outWidth, int outHeight, float timestamp) {
        return null;
    }

    public String name() { return ""; }

    public boolean supportsDirectBuffer() { return true; }
}
