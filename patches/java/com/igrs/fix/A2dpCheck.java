package com.igrs.fix;

import android.bluetooth.BluetoothAdapter;
import android.bluetooth.BluetoothDevice;
import android.bluetooth.BluetoothProfile;

import com.igrs.freelink.MyApplication;

/**
 * MyApplication.a2dpDevices — машина, подключённая по Bluetooth-звуку; по нему главный экран
 * делает активной кнопку «Подключить». Сбрасывается оригиналом только по системному оповещению
 * об отключении A2DP, а на Honor с Android 17 оно до приложения не доходит: после поездки кнопка
 * оставалась активной вне машины. Здесь перед каждой проверкой состояния главного экрана
 * сверяемся с системой.
 */
public final class A2dpCheck {
    private A2dpCheck() {}

    /** Из HomeFragment.checkState. */
    public static void validate() {
        try {
            MyApplication app = MyApplication.getInstance();
            if (app == null) return;
            BluetoothDevice d = app.a2dpDevices;
            if (d == null || app.getCurrent_device() != null) return;
            if (!stillConnected(d)) {
                app.a2dpDevices = null;
                DebugLog.event("A2DP: машина уже не подключена по Bluetooth-звуку, сбрасываю");
            }
        } catch (Throwable ignored) {
        }
    }

    @SuppressWarnings("MissingPermission")
    private static boolean stillConnected(BluetoothDevice d) {
        BluetoothAdapter a = BluetoothAdapter.getDefaultAdapter();
        if (a == null || !a.isEnabled()) return false;
        if (a.getProfileConnectionState(BluetoothProfile.A2DP) == BluetoothProfile.STATE_DISCONNECTED) return false;
        // A2DP к чему-то подключён — проверяем, к машине ли (скрытый, но доступный BluetoothDevice.isConnected)
        try {
            Object r = BluetoothDevice.class.getMethod("isConnected").invoke(d);
            if (r instanceof Boolean) return (Boolean) r;
        } catch (Throwable ignored) {
        }
        return true;
    }
}
