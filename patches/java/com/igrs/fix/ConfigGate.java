package com.igrs.fix;

import android.app.Service;
import android.content.Context;
import android.content.pm.ActivityInfo;
import android.content.res.Configuration;
import android.view.WindowManager;

/**
 * ScreenRecordService.onConfigurationChanged в оригинале пересоздаёт виртуальный экран и кодировщик
 * на любое изменение конфигурации. В поездке машина каждые пару секунд переподключает свою клавиатуру
 * (Bluetooth HID), конфигурация меняется (keyboard, navigation), и картинка на машине замирает.
 * Здесь: перезапуск только если изменились ориентация, размер, плотность экрана или поворот дисплея.
 */
public final class ConfigGate {
    private ConfigGate() {}

    private static final int SCREEN_MASK = ActivityInfo.CONFIG_ORIENTATION | ActivityInfo.CONFIG_SCREEN_SIZE
            | ActivityInfo.CONFIG_SMALLEST_SCREEN_SIZE | ActivityInfo.CONFIG_DENSITY | ActivityInfo.CONFIG_SCREEN_LAYOUT;

    private static int owner;
    private static Configuration last;
    private static int lastRotation = -1;

    /** Вызывается в ScreenRecordService.onConfigurationChanged перед startRec. false — кодировщик не трогать. */
    public static synchronized boolean needRestart(Service s, Configuration c) {
        try {
            int rotation = rotation(s);
            int id = System.identityHashCode(s);
            if (last == null || owner != id) {
                // первый вызов в этом сервисе: ведём себя как оригинал
                owner = id;
                last = new Configuration(c);
                lastRotation = rotation;
                DebugLog.event("config: первый вызов, перезапуск как в оригинале");
                return true;
            }
            int diff = last.diff(c);
            boolean restart = (diff & SCREEN_MASK) != 0 || rotation != lastRotation;
            DebugLog.event("config: diff=0x" + Integer.toHexString(diff) + " rotation " + lastRotation + "→" + rotation
                    + " keyboard=" + c.keyboard + " hardKeyboardHidden=" + c.hardKeyboardHidden
                    + " navigation=" + c.navigation + (restart ? " → перезапуск кодировщика" : " → без перезапуска"));
            last = new Configuration(c);
            lastRotation = rotation;
            return restart;
        } catch (Throwable t) {
            return true;
        }
    }

    private static int rotation(Service s) {
        try {
            WindowManager wm = (WindowManager) s.getSystemService(Context.WINDOW_SERVICE);
            return wm.getDefaultDisplay().getRotation();
        } catch (Throwable t) {
            return -1;
        }
    }
}
