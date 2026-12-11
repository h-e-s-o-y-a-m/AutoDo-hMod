package com.igrs.fix;

import android.content.Context;
import android.net.wifi.WifiManager;
import android.os.Build;

/**
 * Держит Wi-Fi без энергосбережения, пока подключена машина: иначе кадры приходят пачками.
 * LOW_LATENCY действует, пока приложение на экране; HIGH_PERF — в фоне.
 * Вызывается из MyApplication.setCurrent_device: устройство есть — захват, null — освобождение.
 */
public final class SessionLocks {
    private static WifiManager.WifiLock lowLatency;
    private static WifiManager.WifiLock highPerf;

    private SessionLocks() {}

    public static synchronized void onDevice(Context ctx, Object device) {
        ServiceForeground.setConnected(device != null);
        try {
            if (device != null) {
                if (highPerf == null) {
                    WifiManager wm = (WifiManager) ctx.getApplicationContext().getSystemService(Context.WIFI_SERVICE);
                    if (wm == null) return;
                    highPerf = create(wm, WifiManager.WIFI_MODE_FULL_HIGH_PERF, "hmod:perf");
                    if (Build.VERSION.SDK_INT >= 29) {
                        lowLatency = create(wm, WifiManager.WIFI_MODE_FULL_LOW_LATENCY, "hmod:lowlat");
                    }
                }
                acquire(highPerf);
                acquire(lowLatency);
            } else {
                release(lowLatency);
                release(highPerf);
            }
        } catch (Throwable ignored) {
            // без блокировок трансляция работает как в оригинале
        }
    }

    private static WifiManager.WifiLock create(WifiManager wm, int mode, String tag) {
        WifiManager.WifiLock l = wm.createWifiLock(mode, tag);
        l.setReferenceCounted(false);
        return l;
    }

    private static void acquire(WifiManager.WifiLock l) {
        if (l != null && !l.isHeld()) l.acquire();
    }

    private static void release(WifiManager.WifiLock l) {
        if (l != null && l.isHeld()) l.release();
    }
}
