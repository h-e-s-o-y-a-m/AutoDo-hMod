package com.igrs.fix;

import android.os.SystemClock;
import android.util.Log;
import com.igrs.medialib.ScreenRecordManager;
import io.netty.channel.Channel;

/**
 * Ограничение очереди видеокадров к машине.
 *
 * Оригинал отправлял каждый кадр через writeAndFlush, не проверяя Channel.isWritable().
 * На слабом Wi-Fi Direct исходящий буфер Netty рос без предела: картинка на машине
 * отставала на секунды, росла память.
 *
 * Здесь: пока канал не готов к записи, кадры выбрасываются. Когда канал снова готов,
 * просим у кодировщика ключевой кадр и до его прихода промежуточные кадры не шлём,
 * чтобы у машины не было «битой» картинки.
 *
 * Ключевой кадр помечает EncodeThread перед вызовом sendVideoMessage (markKeyFrame),
 * цепочка вызовов до NettyClient.sendVideoMessage синхронная, в том же потоке.
 */
public final class VideoGate {
    private static final String TAG = "AutoDoFix";
    private static final long KEY_REQUEST_INTERVAL_MS = 500;

    private static final ThreadLocal<Boolean> NEXT_IS_KEY = new ThreadLocal<>();
    private static volatile boolean waitingForKey;
    private static volatile long lastKeyRequest;
    private static volatile long dropped;

    private VideoGate() {
    }

    /** Новая сессия с машиной: состояние прошлой сессии (ожидание ключевого кадра) не переносим. */
    public static void reset() {
        waitingForKey = false;
        dropped = 0;
        lastKeyRequest = 0;
    }

    /** Вызывается в EncodeThread перед отправкой ключевого кадра. */
    public static void markKeyFrame() {
        NEXT_IS_KEY.set(Boolean.TRUE);
    }

    /** Вызывается в начале NettyClient.sendVideoMessage. false — кадр не отправлять. */
    public static boolean allow(Channel channel) {
        boolean key = Boolean.TRUE.equals(NEXT_IS_KEY.get());
        NEXT_IS_KEY.set(Boolean.FALSE);
        if (channel == null) {
            return true;
        }
        try {
            if (!channel.isWritable()) {
                if (!waitingForKey) {
                    Log.w(TAG, "video: channel congested, dropping frames until next key frame");
                }
                waitingForKey = true;
                dropped++;
                return false;
            }
            if (waitingForKey) {
                if (key) {
                    Log.i(TAG, "video: resumed on key frame, dropped=" + dropped);
                    waitingForKey = false;
                    dropped = 0;
                    return true;
                }
                requestKeyThrottled();
                dropped++;
                return false;
            }
        } catch (Throwable t) {
            return true;
        }
        return true;
    }

    private static void requestKeyThrottled() {
        long now = SystemClock.uptimeMillis();
        if (now - lastKeyRequest < KEY_REQUEST_INTERVAL_MS) {
            return;
        }
        lastKeyRequest = now;
        try {
            ScreenRecordManager m = ScreenRecordManager.getInstance();
            if (m != null) {
                m.requestKey();
            }
        } catch (Throwable t) {
            Log.e(TAG, "requestKey failed", t);
        }
    }
}
