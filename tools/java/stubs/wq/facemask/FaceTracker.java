package wq.facemask;

public class FaceTracker {
    public static class Pose {
        public boolean valid;
        public float cx;
        public float cy;
        public float hw;
        public float roll;
        public float yaw;
        public float pitch;
        public float fade = 1f;
    }
}
