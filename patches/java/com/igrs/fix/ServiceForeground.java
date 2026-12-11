package com.igrs.fix;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.Context;
import android.content.Intent;
import android.os.Build;

/**
 * Делает BaseService foreground-сервисом: система не выгружает процесс, пока приложение
 * ждёт машину или транслирует. Тихое уведомление в канале низкой важности,
 * текст меняется при подключении и отключении машины.
 */
public final class ServiceForeground {
    private static final String CHANNEL = "hmod_service";
    private static final int ID = 7302;
    private static volatile Service service;
    private static volatile boolean connected;

    private ServiceForeground() {}

    /** Из BaseService.onCreate. На Android 12+ из фона система может запретить — тогда работаем как раньше. */
    public static void start(Service s) {
        try {
            NotificationManager nm = (NotificationManager) s.getSystemService(Context.NOTIFICATION_SERVICE);
            if (nm != null && nm.getNotificationChannel(CHANNEL) == null) {
                NotificationChannel ch = new NotificationChannel(CHANNEL, "Связь с машиной", NotificationManager.IMPORTANCE_LOW);
                ch.setDescription("AutoDo hMod работает в фоне и ждёт подключения машины");
                ch.setShowBadge(false);
                nm.createNotificationChannel(ch);
            }
            s.startForeground(ID, build(s, connected));
            service = s;
        } catch (Throwable ignored) {
        }
    }

    /** Из BaseService.onDestroy. */
    public static void stop(Service s) {
        try {
            if (service == s) service = null;
            if (Build.VERSION.SDK_INT >= 24) s.stopForeground(Service.STOP_FOREGROUND_REMOVE);
            else s.stopForeground(true);
        } catch (Throwable ignored) {
        }
    }

    /** Из MyApplication.setCurrent_device (через SessionLocks). */
    public static void setConnected(boolean c) {
        if (connected == c) return;
        connected = c;
        if (c) TouchProbe.reset();
        DebugLog.event(c ? "машина подключена" : "машина отключена");
        DebugLog.snapshot(c ? "подключение" : "отключение");
        Service s = service;
        if (s == null) return;
        try {
            NotificationManager nm = (NotificationManager) s.getSystemService(Context.NOTIFICATION_SERVICE);
            if (nm != null) nm.notify(ID, build(s, c));
        } catch (Throwable ignored) {
        }
    }

    private static Notification build(Context ctx, boolean c) {
        Intent open = ctx.getPackageManager().getLaunchIntentForPackage(ctx.getPackageName());
        if (open != null) open.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_RESET_TASK_IF_NEEDED);
        PendingIntent pi = open == null ? null : PendingIntent.getActivity(ctx, ID, open,
                PendingIntent.FLAG_IMMUTABLE | PendingIntent.FLAG_UPDATE_CURRENT);
        int icon = ctx.getResources().getIdentifier("ic_stat_hmod", "drawable", ctx.getPackageName());
        if (icon == 0) icon = ctx.getApplicationInfo().icon;
        Notification.Builder b = new Notification.Builder(ctx, CHANNEL)
                .setSmallIcon(icon)
                .setContentTitle("AutoDo hMod")
                .setContentText(c ? "Машина подключена" : "Ждёт подключения машины")
                .setOngoing(true)
                .setShowWhen(false)
                .setOnlyAlertOnce(true)
                .setCategory(Notification.CATEGORY_SERVICE);
        if (pi != null) b.setContentIntent(pi);
        if (Build.VERSION.SDK_INT >= 31) b.setForegroundServiceBehavior(Notification.FOREGROUND_SERVICE_IMMEDIATE);
        return b.build();
    }
}
