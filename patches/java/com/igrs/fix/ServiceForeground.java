package com.igrs.fix;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;

import com.igrs.freelink.MyApplication;
import com.igrs.util.Common;
import com.igrs.util.RuntimeInfo;

/**
 * Делает BaseService foreground-сервисом: система не выгружает процесс, пока приложение
 * ждёт машину или транслирует. Тихое уведомление в канале низкой важности:
 *  - текст меняется при подключении и отключении машины;
 *  - при подключённой машине есть кнопка «Отключить» (то же, что кнопка на главном экране);
 *  - в режиме «Отладка подключения» во время сессии показывает статистику трансляции.
 */
public final class ServiceForeground {
    private static final String CHANNEL = "hmod_service";
    private static final int ID = 7302;
    static final String ACTION_DISCONNECT = "com.igrs.auto.fix.HMOD_DISCONNECT";
    private static final long STATS_MS = 5000;

    private static volatile Service service;
    private static volatile boolean connected;
    private static BroadcastReceiver receiver;
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final Runnable STATS = new Runnable() {
        @Override public void run() {
            refresh();
            if (connected && DebugLog.isEnabled()) MAIN.postDelayed(this, STATS_MS);
        }
    };

    private ServiceForeground() {}

    public static boolean isConnected() {
        return connected;
    }

    /** Из BaseService.onCreate. На Android 12+ из фона система может запретить — тогда работаем как раньше. */
    public static void start(Service s) {
        try {
            NotificationManager nm = (NotificationManager) s.getSystemService(Context.NOTIFICATION_SERVICE);
            if (nm != null && nm.getNotificationChannel(CHANNEL) == null) {
                NotificationChannel ch = new NotificationChannel(CHANNEL, Txt.t("ch_name"), NotificationManager.IMPORTANCE_LOW);
                ch.setDescription(Txt.t("ch_desc"));
                ch.setShowBadge(false);
                nm.createNotificationChannel(ch);
            }
            s.startForeground(ID, build(s, connected));
            service = s;
            registerReceiver(s);
        } catch (Throwable ignored) {
        }
    }

    /** Из BaseService.onDestroy. */
    public static void stop(Service s) {
        try {
            if (service == s) service = null;
            unregisterReceiver(s);
            if (Build.VERSION.SDK_INT >= 24) s.stopForeground(Service.STOP_FOREGROUND_REMOVE);
            else s.stopForeground(true);
        } catch (Throwable ignored) {
        }
    }

    /** Из MyApplication.setCurrent_device (через SessionLocks). */
    public static void setConnected(boolean c) {
        if (connected == c) return;
        connected = c;
        if (c) { TouchProbe.reset(); VideoGate.reset(); }
        DebugLog.event(c ? "машина подключена" : "машина отключена");
        DebugLog.snapshot(c ? "подключение" : "отключение");
        refresh();
        MAIN.removeCallbacks(STATS);
        if (c && DebugLog.isEnabled()) MAIN.postDelayed(STATS, STATS_MS);
        Service s = service;
        if (s != null) HmodTile.requestUpdate(s);
        if (c && s != null) HidSdp.onConnected(s);
    }

    /** Режим отладки включили или выключили во время сессии. */
    public static void onDebugChanged() {
        MAIN.removeCallbacks(STATS);
        if (connected && DebugLog.isEnabled()) MAIN.post(STATS);
        else refresh();
    }

    static void refresh() {
        Service s = service;
        if (s == null) return;
        try {
            NotificationManager nm = (NotificationManager) s.getSystemService(Context.NOTIFICATION_SERVICE);
            if (nm != null) nm.notify(ID, build(s, connected));
        } catch (Throwable ignored) {
        }
    }

    /** То же, что делает кнопка на главном экране при подключённой машине. */
    static void disconnect() {
        MAIN.post(new Runnable() {
            @Override public void run() {
                try {
                    DebugLog.event("отключение из уведомления");
                    MyApplication app = MyApplication.getInstance();
                    if (app == null || app.getCurrent_device() == null) {
                        // приложение уже отключилось, а уведомление отстало — убираем кнопку
                        DebugLog.event("отключать нечего: устройство уже сброшено");
                        setConnected(false);
                        return;
                    }
                    app.setOperate_device(null);
                    Common.isMyStopScreenCapture = true;
                    app.setCurrent_device(null);
                } catch (Throwable t) {
                    DebugLog.event("disconnect: " + t);
                }
            }
        });
    }

    private static void registerReceiver(Service s) {
        if (receiver != null) return;
        receiver = new BroadcastReceiver() {
            @Override public void onReceive(Context ctx, Intent i) {
                if (ACTION_DISCONNECT.equals(i.getAction())) disconnect();
            }
        };
        // отправлять может только приложение с нашей подписью
        String perm = s.getPackageName() + ".DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION";
        s.registerReceiver(receiver, new IntentFilter(ACTION_DISCONNECT), perm, null);
    }

    private static void unregisterReceiver(Service s) {
        if (receiver == null) return;
        try { s.unregisterReceiver(receiver); } catch (Throwable ignored) {}
        receiver = null;
    }

    static String stats() {
        int mbit10 = Math.round(RuntimeInfo.info_bit * 8f / 100000f); // байты/с → десятые Мбит/с
        return Txt.t("stats_fps") + " " + RuntimeInfo.info_send_fps + "/" + RuntimeInfo.info_fps
                + " · " + (mbit10 / 10) + "," + (mbit10 % 10) + " " + Txt.t("mbit")
                + " · Wi-Fi " + RuntimeInfo.info_speed + " " + Txt.t("mbit");
    }

    private static Notification build(Context ctx, boolean c) {
        Intent open = ctx.getPackageManager().getLaunchIntentForPackage(ctx.getPackageName());
        if (open != null) open.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_RESET_TASK_IF_NEEDED);
        PendingIntent pi = open == null ? null : PendingIntent.getActivity(ctx, ID, open,
                PendingIntent.FLAG_IMMUTABLE | PendingIntent.FLAG_UPDATE_CURRENT);
        int icon = ctx.getResources().getIdentifier("ic_stat_hmod", "drawable", ctx.getPackageName());
        if (icon == 0) icon = ctx.getApplicationInfo().icon;
        String text = c ? Txt.t("car_connected") : Txt.t("car_waiting");
        Notification.Builder b = new Notification.Builder(ctx, CHANNEL)
                .setSmallIcon(icon)
                .setContentTitle("AutoDo hMod")
                .setContentText(text)
                .setOngoing(true)
                .setShowWhen(false)
                .setOnlyAlertOnce(true)
                .setCategory(Notification.CATEGORY_SERVICE);
        if (c && DebugLog.isEnabled()) {
            String st = stats();
            b.setSubText(Txt.t("debug"));
            b.setStyle(new Notification.BigTextStyle().bigText(text + "\n" + st));
            b.setContentText(st);
        }
        if (pi != null) b.setContentIntent(pi);
        if (c) {
            Intent d = new Intent(ACTION_DISCONNECT).setPackage(ctx.getPackageName());
            PendingIntent dpi = PendingIntent.getBroadcast(ctx, ID + 1, d,
                    PendingIntent.FLAG_IMMUTABLE | PendingIntent.FLAG_UPDATE_CURRENT);
            b.addAction(new Notification.Action.Builder((android.graphics.drawable.Icon) null, Txt.t("disconnect"), dpi).build());
        }
        if (Build.VERSION.SDK_INT >= 31) b.setForegroundServiceBehavior(Notification.FOREGROUND_SERVICE_IMMEDIATE);
        return b.build();
    }
}
