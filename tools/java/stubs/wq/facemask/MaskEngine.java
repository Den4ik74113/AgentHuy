package wq.facemask;

public class MaskEngine {
    public String lastError;

    public MaskEngine(Config cfg) {
    }

    /**
     * Hot-swaps only the mask settings while keeping the face tracker and the
     * MediaPipe session alive.  Returns false (and keeps the previous mask)
     * when the new mask cannot be loaded.
     */
    public boolean applyConfig(Config cfg) {
        return true;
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
