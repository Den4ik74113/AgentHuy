package wq.facemask;

import java.nio.ByteBuffer;

public interface FaceBackend {
    void close();
    Result detect(int[] rgba, int width, int height, int rotation, float timestamp);
    Result detectBuffer(ByteBuffer buffer, int width, int height, int rotation, float timestamp);
    String name();
    boolean supportsDirectBuffer();

    final class Result {
        public float cx;
        public float cy;
        public float hw;
        public float roll;
        public float yaw;
        public float pitch;
        public boolean valid;
        public boolean eyes;

        public boolean hasBox() { return valid; }
        public boolean hasEyes() { return eyes; }
    }
}
