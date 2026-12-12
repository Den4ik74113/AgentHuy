package wq.facemask;

import java.nio.ByteBuffer;

/**
 * Runs MediaPipe detection on a worker thread and immediately returns the
 * previous result to the video pipeline.  Detection therefore overlaps with
 * decoding, mask rendering and encoding instead of blocking them.
 *
 * The first call is synchronous so the very first frames already have a face
 * box.  Only one frame is kept in flight; if the worker is still busy on the
 * next cascade tick, that tick reuses the last result and the frame is
 * skipped.  MediaPipe is not thread safe, so the wrapped backend is only
 * touched by this worker (or by the synchronous first call).
 */
final class AsyncBackend implements FaceBackend {

    private final FaceBackend inner;
    private final Object lock = new Object();
    private final Object innerLock = new Object();
    private final Thread worker;

    private ByteBuffer pendingBuffer;
    private int pendingW;
    private int pendingH;
    private int pendingRotation;
    private float pendingTimestamp;
    private boolean hasPending;
    private boolean busy;
    private boolean first = true;
    private boolean closed;
    private Result last;
    private String error;

    AsyncBackend(FaceBackend inner) {
        this.inner = inner;
        this.worker = new Thread(new Worker());
        this.worker.setName("facemask-mp-async");
        this.worker.setDaemon(true);
        this.worker.start();
    }

    private final class Worker implements Runnable {
        @Override
        public void run() {
            while (true) {
                ByteBuffer buffer;
                int width;
                int height;
                int rotation;
                float timestamp;
                synchronized (lock) {
                    while (!hasPending && !closed) {
                        try {
                            lock.wait();
                        } catch (InterruptedException e) {
                            return;
                        }
                    }
                    if (closed) {
                        return;
                    }
                    buffer = pendingBuffer;
                    width = pendingW;
                    height = pendingH;
                    rotation = pendingRotation;
                    timestamp = pendingTimestamp;
                    hasPending = false;
                    busy = true;
                }

                Result result = null;
                String failure = null;
                try {
                    synchronized (innerLock) {
                        result = inner.detectBuffer(buffer, width, height, rotation, timestamp);
                    }
                } catch (Throwable t) {
                    failure = t.toString();
                }

                synchronized (lock) {
                    if (failure == null) {
                        last = result;
                        error = null;
                    } else {
                        error = failure;
                    }
                    busy = false;
                    lock.notifyAll();
                }
            }
        }
    }

    @Override
    public Result detectBuffer(ByteBuffer buffer, int width, int height, int rotation, float timestamp) {
        if (first) {
            first = false;
            Result result;
            synchronized (innerLock) {
                result = inner.detectBuffer(buffer, width, height, rotation, timestamp);
            }
            synchronized (lock) {
                last = result;
            }
            return result;
        }

        synchronized (lock) {
            if (closed) {
                return last;
            }
            if (error != null) {
                throw new IllegalStateException(error);
            }
            if (!busy && !hasPending) {
                int size = buffer.capacity();
                if (pendingBuffer == null || pendingBuffer.capacity() < size) {
                    pendingBuffer = ByteBuffer.allocateDirect(size);
                }
                pendingBuffer.clear();
                buffer.rewind();
                pendingBuffer.put(buffer);
                pendingBuffer.flip();
                pendingW = width;
                pendingH = height;
                pendingRotation = rotation;
                pendingTimestamp = timestamp;
                hasPending = true;
                lock.notifyAll();
            }
            return last;
        }
    }

    @Override
    public Result detect(int[] rgba, int width, int height, int rotation, float timestamp) {
        synchronized (innerLock) {
            return inner.detect(rgba, width, height, rotation, timestamp);
        }
    }

    @Override
    public boolean supportsDirectBuffer() {
        return inner.supportsDirectBuffer();
    }

    @Override
    public String name() {
        return inner.name() + " async";
    }

    @Override
    public void close() {
        synchronized (lock) {
            closed = true;
            hasPending = false;
            lock.notifyAll();
        }
        boolean interrupted = false;
        while (worker.isAlive()) {
            try {
                worker.join(250);
            } catch (InterruptedException e) {
                interrupted = true;
                break;
            }
            if (!worker.isAlive()) {
                break;
            }
        }
        synchronized (innerLock) {
            inner.close();
        }
        if (interrupted) {
            Thread.currentThread().interrupt();
        }
    }
}
