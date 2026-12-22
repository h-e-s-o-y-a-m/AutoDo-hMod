package com.igrs.fix;

import android.app.ActivityManager;
import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.os.Build;
import com.igrs.common.L;
import java.util.Locale;

/**
 * Запуск окна захвата экрана (ScreenCaptureActivity) без выдёргивания AutoDo на передний план.
 *
 * Оригинал вызывал context.startActivity(intent) с FLAG_ACTIVITY_NEW_TASK на каждой новой
 * TCP-сессии с машиной, в том числе из фона. Здесь:
 *  - если у приложения есть видимое окно, activity запускается как раньше;
 *  - если приложение в фоне, вместо запуска показывается уведомление, по тапу на которое
 *    открывается то же окно захвата.
 */
public final class CaptureLauncher {
    private static final String TAG = "AutoDoFix";
    private static final String CHANNEL_ID = "autodo_capture_request";
    private static final int NOTIFICATION_ID = 7301;

    private CaptureLauncher() {
    }

    /**
     * Заменяет MediaProjectionManager.createScreenCaptureIntent() в ScreenCaptureActivity.
     * На Android 14+ системный диалог может предложить «одно приложение»; тогда машина
     * получает чёрный экран, как только пользователь из него выходит. Просим весь экран.
     */
    public static Intent createCaptureIntent(android.media.projection.MediaProjectionManager mpm) {
        if (Build.VERSION.SDK_INT >= 34) {
            try {
                return mpm.createScreenCaptureIntent(
                        android.media.projection.MediaProjectionConfig.createConfigForDefaultDisplay());
            } catch (Throwable t) {
                L.e(TAG, "createScreenCaptureIntent(config) failed, fallback: " + LogFile.shortTrace(t));
            }
        }
        return mpm.createScreenCaptureIntent();
    }

    /** Заменяет context.startActivity(intent) в ScreenRecordManager.start(...). */
    public static void start(Context context, Intent intent) {
        if (isForeground()) {
            L.i(TAG, "app in foreground, starting capture activity");
            context.startActivity(intent);
            return;
        }
        L.i(TAG, "app in background, posting notification instead of starting activity");
        try {
            postNotification(context, intent);
        } catch (Throwable t) {
            L.e(TAG, "postNotification failed: " + LogFile.shortTrace(t));
        }
    }

    /** Убирает уведомление: окно захвата открылось или сессия закончилась. */
    public static void cancel(Context context) {
        try {
            NotificationManager nm = (NotificationManager) context.getSystemService(Context.NOTIFICATION_SERVICE);
            if (nm != null) {
                nm.cancel(NOTIFICATION_ID);
            }
        } catch (Throwable t) {
            L.e(TAG, "cancel failed: " + LogFile.shortTrace(t));
        }
    }

    /** true, если у процесса есть видимая пользователю activity (IMPORTANCE_FOREGROUND). */
    static boolean isForeground() {
        try {
            ActivityManager.RunningAppProcessInfo info = new ActivityManager.RunningAppProcessInfo();
            ActivityManager.getMyMemoryState(info);
            return info.importance == ActivityManager.RunningAppProcessInfo.IMPORTANCE_FOREGROUND;
        } catch (Throwable t) {
            // Не смогли определить: ведём себя как оригинал.
            return true;
        }
    }

    private static void postNotification(Context context, Intent intent) {
        NotificationManager nm = (NotificationManager) context.getSystemService(Context.NOTIFICATION_SERVICE);
        if (nm == null) {
            return;
        }
        boolean ru = "ru".equals(Locale.getDefault().getLanguage());
        String channelName = ru ? "Запуск трансляции на машину" : "Start casting to car";
        String title = ru ? "AutoDo hMod: машина ждёт трансляцию" : "AutoDo hMod: car is waiting for casting";
        String text = ru ? "Нажмите, чтобы разрешить трансляцию экрана" : "Tap to allow screen casting";

        if (Build.VERSION.SDK_INT >= 26) {
            NotificationChannel channel = new NotificationChannel(CHANNEL_ID, channelName, NotificationManager.IMPORTANCE_HIGH);
            nm.createNotificationChannel(channel);
        }

        int flags = PendingIntent.FLAG_UPDATE_CURRENT;
        if (Build.VERSION.SDK_INT >= 23) {
            flags |= PendingIntent.FLAG_IMMUTABLE;
        }
        PendingIntent pi = PendingIntent.getActivity(context, NOTIFICATION_ID, intent, flags);

        Notification.Builder b = Build.VERSION.SDK_INT >= 26
                ? new Notification.Builder(context, CHANNEL_ID)
                : new Notification.Builder(context);
        b.setSmallIcon(context.getApplicationInfo().icon)
                .setContentTitle(title)
                .setContentText(text)
                .setContentIntent(pi)
                .setAutoCancel(true)
                .setOnlyAlertOnce(true);
        nm.notify(NOTIFICATION_ID, b.build());
    }
}
