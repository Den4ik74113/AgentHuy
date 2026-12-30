package wq.switchcut;

import android.media.Image;
import android.media.MediaCodec;
import android.media.MediaExtractor;
import android.media.MediaFormat;
import android.media.MediaMuxer;

import java.io.File;
import java.io.FileInputStream;
import java.nio.ByteBuffer;

/**
 * Trim-only MP4 pipeline (no masks, no native libraries).
 *
 * <p>Decodes the video track, re-encodes H.264 with the cut intervals from
 * {@link SwitchTrim} applied to presentation times, and copies the audio track
 * with the same timestamp shift. The output keeps A/V sync and has the cut
 * frames physically removed, so players do not show the camera-switch freeze.
 * Encoding is done because H.264 cannot drop arbitrary frames by remuxing.</p>
 */
public final class TrimPipeline {

    private static final int TIMEOUT_US = 2000;
    private static final int MUXER_MP4 = 0;
    private static final String VIDEO_MIME = "video/avc";

    private MediaExtractor videoEx;
    private MediaExtractor audioEx;
    private MediaFormat audioFormat;
    private MediaCodec decoder;
    private MediaCodec encoder;
    private MediaMuxer muxer;
    private int videoTrack = -1;
    private int audioTrack = -1;
    private boolean muxStarted;
    private boolean muxStopped;

    private byte[] encY = new byte[0];
    private byte[] encU = new byte[0];
    private byte[] encV = new byte[0];
    private final java.util.ArrayList<FileInputStream> openStreams = new java.util.ArrayList<FileInputStream>();

    private TrimPipeline() {
    }

    /** Returns an empty string on success, or a short error text. */
    public static String trim(String src, String dst, String spec) {
        TrimPipeline p = new TrimPipeline();
        try {
            p.process(src, dst, spec);
            p.cleanup();
            return "";
        } catch (Throwable t) {
            p.cleanup();
            try {
                new File(dst).delete();
            } catch (Throwable ignored) {
            }
            String msg = t.getMessage();
            return t.getClass().getSimpleName() + (msg == null ? "" : ": " + msg);
        }
    }

    private void process(String src, String dst, String spec) throws Exception {
        SwitchTrim.configure(spec);
        if (!SwitchTrim.isEnabled()) {
            throw new IllegalStateException("trim disabled");
        }

        videoEx = openExtractor(src);
        int[] tracks = scan(videoEx);
        int videoTrackIdx = tracks[0];
        int audioTrackIdx = tracks[1];
        if (videoTrackIdx < 0) {
            throw new IllegalStateException("no video track");
        }
        videoEx.selectTrack(videoTrackIdx);
        MediaFormat inFormat = videoEx.getTrackFormat(videoTrackIdx);

        String mime = inFormat.getString("mime");
        if (mime == null) mime = VIDEO_MIME;
        int width = inFormat.getInteger("width");
        int height = inFormat.getInteger("height");
        int rotation = 0;
        if (inFormat.containsKey("rotation-degrees")) {
            try {
                rotation = inFormat.getInteger("rotation-degrees");
            } catch (Throwable ignored) {
            }
        }
        int frameRate = 30;
        if (inFormat.containsKey("frame-rate")) {
            try {
                frameRate = inFormat.getInteger("frame-rate");
            } catch (Throwable ignored) {
            }
        }
        if (frameRate <= 0 || frameRate > 120) frameRate = 30;
        int bitrate = 0;
        if (inFormat.containsKey("bitrate")) {
            try {
                bitrate = inFormat.getInteger("bitrate");
            } catch (Throwable ignored) {
            }
        }
        boolean rotated = rotation == 90 || rotation == 270;
        int outW = rotated ? height : width;
        int outH = rotated ? width : height;
        int evenW = outW & -2;
        int evenH = outH & -2;
        if (evenW < 2 || evenH < 2) {
            throw new IllegalStateException("bad video size " + width + "x" + height);
        }
        if (bitrate < 600000) {
            bitrate = Math.max(900000, evenW * evenH * 5);
        }

        if (audioTrackIdx >= 0) {
            audioEx = openExtractor(src);
            audioEx.selectTrack(audioTrackIdx);
            audioFormat = audioEx.getTrackFormat(audioTrackIdx);
        }

        new File(dst).delete();
        muxer = new MediaMuxer(dst, MUXER_MP4);

        decoder = MediaCodec.createDecoderByType(mime);
        decoder.configure(inFormat, null, null, 0);
        decoder.start();

        MediaFormat encFormat = MediaFormat.createVideoFormat(VIDEO_MIME, evenW, evenH);
        encFormat.setInteger(MediaFormat.KEY_COLOR_FORMAT, 0x7f420888); // COLOR_FormatYUV420Flexible
        encFormat.setInteger(MediaFormat.KEY_BIT_RATE, bitrate);
        encFormat.setInteger(MediaFormat.KEY_FRAME_RATE, frameRate);
        encFormat.setInteger(MediaFormat.KEY_I_FRAME_INTERVAL, 5);

        encoder = MediaCodec.createEncoderByType(VIDEO_MIME);
        encoder.configure(encFormat, null, null, MediaCodec.CONFIGURE_FLAG_ENCODE);
        encoder.start();

        MediaCodec.BufferInfo decInfo = new MediaCodec.BufferInfo();
        MediaCodec.BufferInfo encInfo = new MediaCodec.BufferInfo();
        boolean decoderInputDone = false;
        boolean encoderEosQueued = false;
        boolean encoderDone = false;

        while (!encoderDone) {
            if (!decoderInputDone) {
                int inIdx = decoder.dequeueInputBuffer(TIMEOUT_US);
                if (inIdx >= 0) {
                    ByteBuffer inBuf = decoder.getInputBuffer(inIdx);
                    int size = videoEx.readSampleData(inBuf, 0);
                    if (size < 0) {
                        decoder.queueInputBuffer(inIdx, 0, 0, 0L,
                                MediaCodec.BUFFER_FLAG_END_OF_STREAM);
                        decoderInputDone = true;
                    } else {
                        decoder.queueInputBuffer(inIdx, 0, size,
                                videoEx.getSampleTime(), 0);
                        videoEx.advance();
                    }
                }
            }

            int decOut = decoder.dequeueOutputBuffer(decInfo, TIMEOUT_US);
            if (decOut >= 0) {
                boolean decEos = (decInfo.flags & MediaCodec.BUFFER_FLAG_END_OF_STREAM) != 0;
                if (decInfo.size > 0) {
                    Image frame = decoder.getOutputImage(decOut);
                    if (frame == null) {
                        throw new IllegalStateException("decoder returned no Image");
                    }
                    SwitchTrim.observe(decInfo, encoder);
                    int[] argb = imageToArgb(frame, width, height);
                    frame.close();
                    if (rotation != 0) {
                        argb = YuvUtil.rotate(argb, width, height, rotation);
                    }
                    int aw = rotated ? height : width;
                    int ah = rotated ? width : height;
                    if (aw != outW || ah != outH || aw != evenW || ah != evenH) {
                        argb = crop(argb, aw, ah, evenW, evenH);
                    }
                    ensureEncoderArrays(evenW, evenH);
                    YuvUtil.argbToI420(argb, evenW, evenH, encY, encU, encV);
                    int encIn = -1;
                    while (!encoderDone) {
                        encIn = encoder.dequeueInputBuffer(TIMEOUT_US);
                        if (encIn >= 0) break;
                        encoderDone = drain(encoder, encInfo);
                    }
                    if (encIn >= 0) {
                        Image dstFrame = encoder.getInputImage(encIn);
                        if (dstFrame == null) {
                            throw new IllegalStateException("encoder returned no Image");
                        }
                        Image.Plane[] planes = dstFrame.getPlanes();
                        put(planes[0], encY, evenW, evenH);
                        put(planes[1], encU, evenW / 2, evenH / 2);
                        put(planes[2], encV, evenW / 2, evenH / 2);
                        dstFrame.close();
                        encoder.queueInputBuffer(encIn, 0,
                                evenW * evenH * 3 / 2, decInfo.presentationTimeUs, 0);
                    }
                }
                decoder.releaseOutputBuffer(decOut, false);
                if (decEos && !encoderEosQueued) {
                    encoderEosQueued = true;
                    while (!encoderDone) {
                        int idx = encoder.dequeueInputBuffer(TIMEOUT_US);
                        if (idx >= 0) {
                            encoder.queueInputBuffer(idx, 0, 0,
                                    decInfo.presentationTimeUs,
                                    MediaCodec.BUFFER_FLAG_END_OF_STREAM);
                            break;
                        }
                        encoderDone = drain(encoder, encInfo);
                    }
                }
            }
            if (!encoderDone) {
                encoderDone = drain(encoder, encInfo);
            }
        }

        copyAudio();
        if (!muxStarted) {
            throw new IllegalStateException("no muxed output");
        }
        muxer.stop();
        muxStopped = true;
    }

    private MediaExtractor openExtractor(String src) throws Exception {
        MediaExtractor ex = new MediaExtractor();
        try {
            ex.setDataSource(src);
            return ex;
        } catch (Throwable first) {
            safeRelease(ex);
        }
        // Some containers fail path-based setup until read through an fd.
        // The extractor may keep using the fd, so keep the stream open until
        // cleanup() instead of closing it right after setDataSource().
        FileInputStream fis = new FileInputStream(src);
        try {
            MediaExtractor fdEx = new MediaExtractor();
            try {
                fdEx.setDataSource(fis.getFD());
                openStreams.add(fis);
                return fdEx;
            } catch (Exception e) {
                safeRelease(fdEx);
                throw e;
            }
        } catch (Exception e) {
            try {
                fis.close();
            } catch (Throwable ignored) {
            }
            throw e;
        }
    }

    private static int[] scan(MediaExtractor ex) {
        int video = -1;
        int audio = -1;
        int count = ex.getTrackCount();
        for (int i = 0; i < count; i++) {
            String mime = ex.getTrackFormat(i).getString("mime");
            if (mime == null) continue;
            if (video < 0 && mime.startsWith("video/")) video = i;
            else if (audio < 0 && mime.startsWith("audio/")) audio = i;
        }
        return new int[]{video, audio};
    }

    private void ensureEncoderArrays(int w, int h) {
        int ySize = w * h;
        int uvSize = (w / 2) * (h / 2);
        if (encY.length < ySize) encY = new byte[ySize];
        if (encU.length < uvSize) encU = new byte[uvSize];
        if (encV.length < uvSize) encV = new byte[uvSize];
    }

    private boolean drain(MediaCodec codec, MediaCodec.BufferInfo info) {
        while (true) {
            int idx = codec.dequeueOutputBuffer(info, 0);
            if (idx == MediaCodec.INFO_TRY_AGAIN_LATER) return false;
            if (idx == MediaCodec.INFO_OUTPUT_FORMAT_CHANGED) {
                videoTrack = muxer.addTrack(codec.getOutputFormat());
                if (audioFormat != null) {
                    audioTrack = muxer.addTrack(audioFormat);
                }
                muxer.start();
                muxStarted = true;
                continue;
            }
            if (idx < 0) continue;
            ByteBuffer out = codec.getOutputBuffer(idx);
            if ((info.flags & MediaCodec.BUFFER_FLAG_CODEC_CONFIG) != 0) {
                info.size = 0;
            }
            if (info.size > 0 && muxStarted && out != null && SwitchTrim.keepVideo(info)) {
                out.position(info.offset);
                out.limit(info.offset + info.size);
                muxer.writeSampleData(videoTrack, out, info);
            }
            codec.releaseOutputBuffer(idx, false);
            if ((info.flags & MediaCodec.BUFFER_FLAG_END_OF_STREAM) != 0) {
                return true;
            }
        }
    }

    private void copyAudio() {
        if (audioEx == null || audioTrack < 0 || !muxStarted) return;
        ByteBuffer buf = ByteBuffer.allocate(256 * 1024);
        MediaCodec.BufferInfo info = new MediaCodec.BufferInfo();
        while (true) {
            int size = audioEx.readSampleData(buf, 0);
            if (size < 0) return;
            info.set(0, size, audioEx.getSampleTime(), audioEx.getSampleFlags());
            if (SwitchTrim.keepAudio(info)) {
                muxer.writeSampleData(audioTrack, buf, info);
            }
            audioEx.advance();
        }
    }

    private static byte[] bytes(ByteBuffer src) {
        ByteBuffer dup = src.duplicate();
        dup.rewind();
        byte[] out = new byte[dup.remaining()];
        dup.get(out);
        return out;
    }

    /** Decodes a YUV420 Image (any strides) into ARGB at decoder dimensions. */
    private static int[] imageToArgb(Image image, int width, int height) {
        Image.Plane[] planes = image.getPlanes();
        byte[] y = bytes(planes[0].getBuffer());
        byte[] u = bytes(planes[1].getBuffer());
        byte[] v = bytes(planes[2].getBuffer());
        int iw = Math.min(width, image.getWidth());
        int ih = Math.min(height, image.getHeight());
        int[] out = new int[width * height];
        if (iw == width && ih == height) {
            YuvUtil.yuv420ToArgb(y, planes[0].getRowStride(), planes[0].getPixelStride(),
                    u, planes[1].getRowStride(), planes[1].getPixelStride(),
                    v, planes[2].getRowStride(), planes[2].getPixelStride(),
                    width, height, out);
            return out;
        }
        int[] tmp = new int[iw * ih];
        YuvUtil.yuv420ToArgb(y, planes[0].getRowStride(), planes[0].getPixelStride(),
                u, planes[1].getRowStride(), planes[1].getPixelStride(),
                v, planes[2].getRowStride(), planes[2].getPixelStride(),
                iw, ih, tmp);
        for (int row = 0; row < ih; row++) {
            System.arraycopy(tmp, row * iw, out, row * width, iw);
        }
        return out;
    }

    private static int[] crop(int[] src, int sw, int sh, int dw, int dh) {
        int[] out = new int[dw * dh];
        int cw = Math.min(sw, dw);
        int ch = Math.min(sh, dh);
        for (int row = 0; row < ch; row++) {
            System.arraycopy(src, row * sw, out, row * dw, cw);
        }
        return out;
    }

    private static void put(Image.Plane plane, byte[] data, int w, int h) {
        ByteBuffer buf = plane.getBuffer();
        int rowStride = plane.getRowStride();
        int pixelStride = plane.getPixelStride();
        if (pixelStride == 1) {
            for (int row = 0; row < h; row++) {
                buf.position(row * rowStride);
                buf.put(data, row * w, w);
            }
            return;
        }
        for (int row = 0; row < h; row++) {
            int base = row * rowStride;
            int off = row * w;
            for (int col = 0; col < w; col++) {
                buf.put(base + col * pixelStride, data[off + col]);
            }
        }
    }

    private static void safeRelease(MediaExtractor ex) {
        if (ex != null) {
            try {
                ex.release();
            } catch (Throwable ignored) {
            }
        }
    }

    private void cleanup() {
        if (decoder != null) {
            try {
                decoder.stop();
            } catch (Throwable ignored) {
            }
            try {
                decoder.release();
            } catch (Throwable ignored) {
            }
            decoder = null;
        }
        if (encoder != null) {
            try {
                encoder.stop();
            } catch (Throwable ignored) {
            }
            try {
                encoder.release();
            } catch (Throwable ignored) {
            }
            encoder = null;
        }
        safeRelease(videoEx);
        videoEx = null;
        safeRelease(audioEx);
        audioEx = null;
        for (FileInputStream fis : openStreams) {
            try {
                fis.close();
            } catch (Throwable ignored) {
            }
        }
        openStreams.clear();
        if (muxer != null) {
            if (muxStarted && !muxStopped) {
                try {
                    muxer.stop();
                } catch (Throwable ignored) {
                }
            }
            try {
                muxer.release();
            } catch (Throwable ignored) {
            }
            muxer = null;
            muxStarted = false;
            muxStopped = false;
        }
    }
}
