package com.igrs.fix;

import android.bluetooth.BluetoothAdapter;
import android.bluetooth.BluetoothDevice;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.Handler;
import android.os.Looper;
import android.os.Parcelable;

import com.igrs.freelink.MyApplication;
import com.igrs.freelink.entity.Device;

/**
 * Касания с экрана машины приходят по Bluetooth: машина подключается к телефону как устройство ввода (HID).
 * Телефон запомнил возможности машины при сопряжении, и для обычного Bluetooth в них нет HID (0x1124),
 * HID записан только для Bluetooth LE (0x1812). Подключение HID по обычному Bluetooth Android тогда
 * сразу обрывает. Здесь через несколько секунд после подключения машины просим систему заново
 * запросить у машины список возможностей (публичный BluetoothDevice.fetchUuidsWithSdp) и пишем
 * результат в журнал отладки. Сопряжение и протокол с машиной не меняются.
 */
public final class HidSdp {
    private HidSdp() {}

    private static final long DELAY_MS = 5000;
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static BroadcastReceiver receiver;

    /** Из ServiceForeground.setConnected(true). */
    public static void onConnected(final Context ctx) {
        MAIN.postDelayed(new Runnable() {
            @Override public void run() { refresh(ctx.getApplicationContext()); }
        }, DELAY_MS);
    }

    @SuppressWarnings("MissingPermission")
    static void refresh(Context c) {
        try {
            MyApplication app = MyApplication.getInstance();
            Device d = app == null ? null : app.getCurrent_device();
            if (d == null || d.bt_mac == null || d.bt_mac.isEmpty()) return;
            BluetoothAdapter a = BluetoothAdapter.getDefaultAdapter();
            if (a == null || !a.isEnabled()) return;
            BluetoothDevice car = a.getRemoteDevice(d.bt_mac);
            DebugLog.event("HID SDP: было " + list(car.getUuids()));
            register(c);
            boolean ok = car.fetchUuidsWithSdp();
            DebugLog.event("HID SDP: запрос возможностей машины " + (ok ? "отправлен" : "не отправлен"));
        } catch (Throwable t) {
            DebugLog.event("HID SDP: " + t);
        }
    }

    private static synchronized void register(Context c) {
        if (receiver != null) return;
        receiver = new BroadcastReceiver() {
            @Override public void onReceive(Context ctx, Intent i) {
                try {
                    Parcelable[] u = i.getParcelableArrayExtra(BluetoothDevice.EXTRA_UUID);
                    String s = list(u);
                    DebugLog.event("HID SDP: ответ " + s + (s.contains("1124") ? " — HID по обычному Bluetooth есть" : " — HID по обычному Bluetooth нет"));
                } catch (Throwable t) {
                    DebugLog.event("HID SDP ответ: " + t);
                }
            }
        };
        c.registerReceiver(receiver, new IntentFilter(BluetoothDevice.ACTION_UUID));
    }

    static String list(Parcelable[] u) {
        if (u == null) return "[]";
        StringBuilder sb = new StringBuilder("[");
        for (Parcelable p : u) {
            String s = String.valueOf(p);
            sb.append(s.length() >= 8 && s.startsWith("0000") ? s.substring(4, 8) : s).append(',');
        }
        return sb.append(']').toString();
    }
}
