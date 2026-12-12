package wq.facemask;

import java.nio.ByteBuffer;

/** Compile-time view of the packaged FaceBackend interface. */
public interface FaceBackend {
    void close();
    Result detect(int[] rgba, int width, int height, float timestamp);
    Result detectBuffer(ByteBuffer buffer, int srcWidth, int srcHeight,
                        int outWidth, int outHeight, float timestamp);
    String name();
    boolean supportsDirectBuffer();

    final class Result {
        public float lx;
        public float ly;
        public float rx;
        public float ry;
        public float roll;
        public float yaw;
        public float pitch;
        public float hw;
        public float bx;
        public float by;
        public float bw;
        public float conf;

        public boolean hasBox() { return !Float.isNaN(bx) && !Float.isNaN(bw); }
        public boolean hasEyes() { return !Float.isNaN(lx) && !Float.isNaN(rx); }
    }
}
