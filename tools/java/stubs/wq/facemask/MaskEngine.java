package wq.facemask;

public class MaskEngine {
    public String lastError;

    public MaskEngine(Config cfg) {
    }

    public FaceTracker.Pose process(int[] rgba, int width, int height, float opacity) {
        return null;
    }

    public void renderAt(int[] rgba, int width, int height,
                         float cx, float cy, float hw,
                         float roll, float yaw, float pitch, float time) {
    }

    public void close() {
    }
}
