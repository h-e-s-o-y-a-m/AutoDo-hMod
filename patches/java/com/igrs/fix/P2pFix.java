package com.igrs.fix;

import android.os.Handler;
import android.os.Looper;
import com.igrs.common.L;
import com.igrs.event.P2pEvent;
import com.igrs.p2p.P2pManager;
import com.igrs.util.RuntimeInfo;
import java.lang.reflect.Field;
import org.greenrobot.eventbus.EventBus;

/**
 * Повторы подключения и поиска Wi-Fi Direct без блокировки главного потока.
 *
 * Оригинал:
 *  - при ошибке WifiP2pManager.connect() делал SystemClock.sleep(2000) прямо в колбэке
 *    на главном потоке и повторял попытку бесконечно (retryConnect не сбрасывался);
 *  - после каждой остановки поиска сразу запускал новый, без пауз и без предела.
 */
public final class P2pFix {
    private static final String TAG = "AutoDoFix";
    private static final Handler MAIN = new Handler(Looper.getMainLooper());

    private static final int CONNECT_MAX_RETRIES = 3;
    private static final long CONNECT_RETRY_DELAY_MS = 2000;
    private static final int P2P_FAIL = 10083;

    private static final int DISCOVER_MAX_RESTARTS = 20;
    private static final long DISCOVER_MAX_DELAY_MS = 30000;
    private static final long DISCOVER_IDLE_DELAY_MS = 60000;

    private static int connectRetries;
    private static int discoverRestarts;

    private P2pFix() {
    }

    /** Заменяет sleep(2000) + connect(addr) в P2pManager$4.onFailure. */
    public static void retryConnect(final P2pManager manager, final String address) {
        if (connectRetries >= CONNECT_MAX_RETRIES) {
            L.i(TAG, "p2p connect: retries exhausted, reporting failure");
            connectRetries = 0;
            setBoolean(manager, "retryConnect", false);
            try {
                EventBus.getDefault().post(new P2pEvent(P2P_FAIL, null));
            } catch (Throwable t) {
                L.e(TAG, "post P2P_FAIL failed: " + LogFile.shortTrace(t));
            }
            return;
        }
        connectRetries++;
        L.i(TAG, "p2p connect: retry " + connectRetries + "/" + CONNECT_MAX_RETRIES);
        MAIN.removeCallbacksAndMessages(CONNECT_TOKEN);
        MAIN.postAtTime(new Runnable() {
            @Override
            public void run() {
                // «Отмена» и «Отключить» очищают адрес машины (MyApplication.setCurrent_device(null))
                String target = RuntimeInfo.ser_p2p_mac;
                if (target == null || target.isEmpty()) {
                    L.i(TAG, "p2p connect: cancelled, retry skipped");
                    connectRetries = 0;
                    return;
                }
                manager.connect(address);
            }
        }, CONNECT_TOKEN, android.os.SystemClock.uptimeMillis() + CONNECT_RETRY_DELAY_MS);
    }

    /** Вызывается из P2pManager$4.onSuccess: подключение удалось, счётчики обнуляются. */
    public static void onConnectSuccess() {
        connectRetries = 0;
        discoverRestarts = 0;
    }

    /** Заменяет немедленный discover() после остановки поиска в P2pManager$1. */
    public static void rediscover(final P2pManager manager) {
        // после DISCOVER_MAX_RESTARTS быстрых повторов ищем раз в минуту, а не прекращаем совсем:
        // машину могут включить через полчаса после запуска приложения
        long delay = discoverRestarts >= DISCOVER_MAX_RESTARTS ? DISCOVER_IDLE_DELAY_MS
                : Math.min(DISCOVER_MAX_DELAY_MS, 1000L << Math.min(discoverRestarts, 5));
        if (discoverRestarts < DISCOVER_MAX_RESTARTS) discoverRestarts++;
        MAIN.removeCallbacksAndMessages(DISCOVER_TOKEN);
        MAIN.postAtTime(new Runnable() {
            @Override
            public void run() {
                if (getBoolean(manager, "isConnected")) {
                    return;
                }
                manager.discover();
            }
        }, DISCOVER_TOKEN, android.os.SystemClock.uptimeMillis() + delay);
    }

    /** Вызывается в начале P2pManager.connect(): новая сессия, счётчики с нуля. */
    public static void onNewSession() {
        MAIN.removeCallbacksAndMessages(CONNECT_TOKEN);
        connectRetries = 0;
        discoverRestarts = 0;
    }

    private static final Object CONNECT_TOKEN = new Object();
    private static final Object DISCOVER_TOKEN = new Object();

    private static boolean getBoolean(Object o, String name) {
        try {
            Field f = o.getClass().getDeclaredField(name);
            f.setAccessible(true);
            return f.getBoolean(o);
        } catch (Throwable t) {
            return false;
        }
    }

    private static void setBoolean(Object o, String name, boolean v) {
        try {
            Field f = o.getClass().getDeclaredField(name);
            f.setAccessible(true);
            f.setBoolean(o, v);
        } catch (Throwable t) {
            L.e(TAG, "set " + name + " failed: " + LogFile.shortTrace(t));
        }
    }
}
