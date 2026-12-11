package com.igrs.fix;

import android.app.Activity;
import android.content.Context;
import android.content.res.Configuration;
import android.view.View;
import android.view.Window;

/** Оформление: выбор темы (как в системе / светлая / тёмная) и статус-бар под тему. */
public final class Ui {
    private Ui() {}

    /** 0 — как в системе, 1 — светлая, 2 — тёмная. */
    public static int themeMode(Context c) {
        return c.getSharedPreferences("hmod", 0).getInt("theme", 0);
    }

    /** Из MyApplication.onCreate и при смене темы в настройках. */
    public static void applyTheme(Context c) {
        try {
            int m = themeMode(c);
            // AppCompatDelegate: -1 MODE_NIGHT_FOLLOW_SYSTEM, 1 MODE_NIGHT_NO, 2 MODE_NIGHT_YES
            androidx.appcompat.app.AppCompatDelegate.setDefaultNightMode(m == 1 ? 1 : m == 2 ? 2 : -1);
        } catch (Throwable ignored) {
        }
    }

    private static volatile boolean mainNeedsRecreate;

    public static void setThemeMode(Context c, int m) {
        c.getSharedPreferences("hmod", 0).edit().putInt("theme", m).apply();
        applyTheme(c);
        mainNeedsRecreate = true;
    }

    /**
     * Из MainActivity.onResume и onConfigurationChanged. Главный экран сам обрабатывает uiMode (его onDestroy отключает машину),
     * поэтому пересоздаём его после смены темы, только когда машина не подключена.
     */
    public static void onMainResume(Activity a) {
        int night = isNight(a) ? 1 : 0;
        if (mainNight < 0) mainNight = night;
        boolean systemChanged = night != mainNight;
        if (!(mainNeedsRecreate || systemChanged) || ServiceForeground.isConnected()) return;
        mainNeedsRecreate = false;
        mainNight = -1;
        a.recreate();
    }

    /** Тема, в которой нарисован главный экран: -1 — ещё не знаем. Ловит смену темы системой. */
    private static volatile int mainNight = -1;

    public static boolean isNight(Context c) {
        return (c.getResources().getConfiguration().uiMode & Configuration.UI_MODE_NIGHT_MASK) == Configuration.UI_MODE_NIGHT_YES;
    }

    /** Замена StatusBarUtils.setStatusTransparent_b: прозрачный статус-бар, тёмные значки только в светлой теме. */
    public static void statusBar(Activity a) {
        Window w = a.getWindow();
        w.setStatusBarColor(0);
        int flags = View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN;
        if (!isNight(a)) flags |= View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR;
        w.getDecorView().setSystemUiVisibility(flags);
    }
}
