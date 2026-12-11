package com.igrs.fix;

import android.bluetooth.BluetoothAdapter;
import android.bluetooth.BluetoothDevice;
import android.bluetooth.BluetoothManager;
import android.content.Context;
import android.content.SharedPreferences;
import android.hardware.input.InputManager;
import android.net.wifi.WifiManager;
import android.os.Build;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.ParcelUuid;
import android.os.Process;
import android.view.InputDevice;

import java.io.File;
import java.io.FileWriter;
import java.io.Writer;
import java.text.SimpleDateFormat;
import java.util.Arrays;
import java.util.Date;
import java.util.Locale;
import java.util.Set;

/**
 * Режим «Отладка подключения». Пока он включён, в
 * Android/data/<пакет>/files/hmod_debug/ пишутся:
 *  - debug-*.log: все строки L.* (включая D/V), события сессии, снимки состояния
 *    (Bluetooth и профиль HID, устройства ввода, Wi-Fi, настройки приложения);
 *  - System.out / System.err процесса (стеки printStackTrace) — в тот же debug-*.log;
 *  - logcat-*.log: logcat своего процесса. На прошивках с persist.log.tag=S (Honor)
 *    обычный android.util.Log почти весь глушится, в файл попадает только часть строк.
 * Забрать: adb pull /sdcard/Android/data/com.igrs.auto.fix/files/hmod_debug
 */
public final class DebugLog {
    private DebugLog() {}

    private static final String PREFS = "hmod";
    private static final String KEY = "debug_connection";
    private static final long MAX_FILE = 30L * 1024 * 1024;
    private static final int KEEP_FILES = 12;

    private static volatile boolean enabled;
    private static Context app;
    private static File dir;
    private static Writer out;
    private static long written;
    private static Handler handler;
    private static java.lang.Process logcat;
    private static InputManager.InputDeviceListener inputListener;
    private static java.io.PrintStream origErr, origOut;

    private static final ThreadLocal<SimpleDateFormat> TIME = new ThreadLocal<SimpleDateFormat>() {
        @Override protected SimpleDateFormat initialValue() {
            return new SimpleDateFormat("MM-dd HH:mm:ss.SSS", Locale.US);
        }
    };

    /** Вызывается из MyApplication.onCreate сразу после L.init. */
    public static void init(Context ctx) {
        try {
            app = ctx.getApplicationContext();
            if (prefs().getBoolean(KEY, false)) start();
        } catch (Throwable ignored) {
        }
    }

    public static boolean isEnabled() {
        return enabled;
    }

    public static String dirPath() {
        File f = app == null ? null : new File(app.getExternalFilesDir(null), "hmod_debug");
        return f == null ? "" : f.getAbsolutePath();
    }

    public static void setEnabled(boolean on) {
        prefs().edit().putBoolean(KEY, on).apply();
        if (on) start(); else stop();
    }

    private static SharedPreferences prefs() {
        return app.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
    }

    private static synchronized Handler handler() {
        if (handler == null) {
            HandlerThread t = new HandlerThread("hmod-debug", Process.THREAD_PRIORITY_BACKGROUND);
            t.start();
            handler = new Handler(t.getLooper());
        }
        return handler;
    }

    private static synchronized void start() {
        if (enabled) return;
        enabled = true;
        setLDebug(true);
        handler().post(new Runnable() {
            @Override public void run() {
                openFiles();
                teeStdStreams(true);
                line("=== отладка включена ===");
                snapshot("старт");
                watchInput(true);
            }
        });
    }

    private static synchronized void stop() {
        if (!enabled) return;
        line("=== отладка выключена ===");
        enabled = false;
        setLDebug(false);
        handler().post(new Runnable() {
            @Override public void run() {
                watchInput(false);
                teeStdStreams(false);
                closeFiles();
            }
        });
    }

    /** L.isDebug: при true строки D/V идут в logcat и в файлы. */
    private static void setLDebug(boolean on) {
        try {
            Class.forName("com.igrs.common.L").getField("isDebug").setBoolean(null, on);
        } catch (Throwable ignored) {
        }
    }

    // ---------- запись ----------

    /** Хук из L.writeFile: каждая строка лога приложения. */
    public static void write(String tag, String msg) {
        if (!enabled) return;
        line(tag + ": " + msg);
    }

    /** Событие от модов (сессия, касания и т. п.). */
    public static void event(String msg) {
        if (!enabled) return;
        line("[hmod] " + msg);
    }

    private static void line(String s) {
        final String l = TIME.get().format(new Date()) + " " + Process.myTid() + " " + s + "\n";
        handler().post(new Runnable() {
            @Override public void run() { append(l); }
        });
    }

    private static void append(String l) {
        try {
            if (out == null) return;
            out.write(l);
            written += l.length();
            if (written > MAX_FILE) {
                closeFiles();
                openFiles();
            } else {
                // часто сбрасываем на диск, чтобы не потерять хвост при падении
                out.flush();
            }
        } catch (Throwable ignored) {
        }
    }

    private static void openFiles() {
        try {
            dir = new File(app.getExternalFilesDir(null), "hmod_debug");
            if (!dir.exists() && !dir.mkdirs()) return;
            prune();
            String stamp = new SimpleDateFormat("yyyyMMdd-HHmmss", Locale.US).format(new Date());
            out = new FileWriter(new File(dir, "debug-" + stamp + ".log"), true);
            written = 0;
            startLogcat(new File(dir, "logcat-" + stamp + ".log"));
        } catch (Throwable ignored) {
        }
    }

    private static void closeFiles() {
        try {
            if (out != null) { out.flush(); out.close(); }
        } catch (Throwable ignored) {
        }
        out = null;
        if (logcat != null) {
            try { logcat.destroy(); } catch (Throwable ignored) {}
            logcat = null;
        }
    }

    private static void prune() {
        File[] fs = dir.listFiles();
        if (fs == null || fs.length <= KEEP_FILES) return;
        Arrays.sort(fs, (a, b) -> Long.compare(a.lastModified(), b.lastModified()));
        for (int i = 0; i < fs.length - KEEP_FILES; i++) fs[i].delete();
    }

    private static void startLogcat(File f) {
        try {
            logcat = new ProcessBuilder("logcat", "-v", "threadtime", "--pid=" + Process.myPid(), "-f", f.getAbsolutePath(),
                    "-r", "20480", "-n", "3").redirectErrorStream(true).start();
        } catch (Throwable t) {
            line("logcat не запустился: " + t);
        }
    }

    /** Копия System.out/System.err в журнал: туда идут стеки printStackTrace. */
    private static synchronized void teeStdStreams(boolean on) {
        try {
            if (on && origErr == null) {
                origErr = System.err;
                origOut = System.out;
                System.setErr(new java.io.PrintStream(new Tee(origErr, "stderr"), true));
                System.setOut(new java.io.PrintStream(new Tee(origOut, "stdout"), true));
            } else if (!on && origErr != null) {
                System.setErr(origErr);
                System.setOut(origOut);
                origErr = null;
                origOut = null;
            }
        } catch (Throwable ignored) {
        }
    }

    static final class Tee extends java.io.OutputStream {
        final java.io.OutputStream orig;
        final String name;
        final java.io.ByteArrayOutputStream buf = new java.io.ByteArrayOutputStream();

        Tee(java.io.OutputStream orig, String name) { this.orig = orig; this.name = name; }

        @Override public synchronized void write(int b) throws java.io.IOException {
            orig.write(b);
            if (b == '\n') {
                if (enabled) line(name + ": " + LogSanitizer.clean(buf.toString("UTF-8")));
                buf.reset();
            } else if (buf.size() < 8192) {
                buf.write(b);
            }
        }

        @Override public void flush() throws java.io.IOException { orig.flush(); }
    }

    // ---------- снимки состояния ----------

    /** Снимок состояния: при включении, при подключении и отключении машины. */
    public static void snapshot(final String why) {
        if (!enabled) return;
        handler().post(new Runnable() {
            @Override public void run() { append(buildSnapshot(why)); }
        });
    }

    private static String buildSnapshot(String why) {
        StringBuilder sb = new StringBuilder();
        sb.append(TIME.get().format(new Date())).append(" === снимок: ").append(why).append(" ===\n");
        try {
            sb.append("app ").append(app.getPackageManager().getPackageInfo(app.getPackageName(), 0).versionName)
              .append(" | ").append(Build.MANUFACTURER).append(' ').append(Build.MODEL)
              .append(" | Android ").append(Build.VERSION.RELEASE).append(" (SDK ").append(Build.VERSION.SDK_INT).append(")")
              .append(" | ").append(Build.DISPLAY).append('\n');
        } catch (Throwable t) { sb.append("app: ").append(t).append('\n'); }
        try {
            SharedPreferences c = app.getSharedPreferences("config", 4);
            sb.append("config:");
            for (java.util.Map.Entry<String, ?> e : new java.util.TreeMap<String, Object>(c.getAll()).entrySet()) {
                String k = e.getKey().toLowerCase(Locale.US);
                boolean secret = k.contains("pwd") || k.contains("pass");
                sb.append(' ').append(e.getKey()).append('=').append(secret ? "***" : String.valueOf(e.getValue()));
            }
            sb.append('\n');
        } catch (Throwable t) { sb.append("config: ").append(t).append('\n'); }
        sb.append(bluetooth());
        sb.append(inputDevices());
        try {
            WifiManager w = (WifiManager) app.getSystemService(Context.WIFI_SERVICE);
            sb.append("wifi: enabled=").append(w.isWifiEnabled())
              .append(" p2pSupported=").append(w.isP2pSupported()).append('\n');
        } catch (Throwable t) { sb.append("wifi: ").append(t).append('\n'); }
        sb.append("=== конец снимка ===\n");
        return sb.toString();
    }

    @SuppressWarnings("MissingPermission")
    private static String bluetooth() {
        StringBuilder sb = new StringBuilder();
        try {
            BluetoothManager bm = (BluetoothManager) app.getSystemService(Context.BLUETOOTH_SERVICE);
            BluetoothAdapter a = bm.getAdapter();
            sb.append("bt: enabled=").append(a.isEnabled()).append(" name=").append(a.getName()).append('\n');
            // профили: 1 HEADSET, 2 A2DP, 4 HID_HOST, 5 PAN; 0 нет, 1 подключается, 2 подключено
            for (int p : new int[]{1, 2, 4, 5}) {
                sb.append("  profile ").append(p).append(" state=").append(a.getProfileConnectionState(p)).append('\n');
            }
            Set<BluetoothDevice> bonded = a.getBondedDevices();
            if (bonded != null) {
                for (BluetoothDevice d : bonded) {
                    sb.append("  bonded: ").append(d.getName()).append(" ").append(mask(d.getAddress()))
                      .append(" type=").append(d.getType())
                      .append(" class=0x").append(d.getBluetoothClass() == null ? "?" : Integer.toHexString(d.getBluetoothClass().getDeviceClass()));
                    ParcelUuid[] u = d.getUuids();
                    if (u != null) {
                        sb.append(" uuids=");
                        for (ParcelUuid x : u) sb.append(x.getUuid().toString(), 4, 8).append(',');
                    }
                    sb.append('\n');
                }
            }
        } catch (Throwable t) {
            sb.append("bt: ").append(t).append('\n');
        }
        return sb.toString();
    }

    private static String inputDevices() {
        StringBuilder sb = new StringBuilder("input devices:\n");
        try {
            for (int id : InputDevice.getDeviceIds()) sb.append("  ").append(describe(id)).append('\n');
        } catch (Throwable t) {
            sb.append("  ").append(t).append('\n');
        }
        return sb.toString();
    }

    private static String describe(int id) {
        InputDevice d = InputDevice.getDevice(id);
        if (d == null) return "#" + id + " (нет)";
        return "#" + id + " " + d.getName() + " vendor=0x" + Integer.toHexString(d.getVendorId())
                + " product=0x" + Integer.toHexString(d.getProductId()) + " sources=0x" + Integer.toHexString(d.getSources())
                + (Build.VERSION.SDK_INT >= 29 ? " external=" + d.isExternal() : "") + " enabled=" + d.isEnabled();
    }

    /** Подключение и отключение устройств ввода: так видно, появилась ли машина как HID. */
    private static void watchInput(boolean on) {
        try {
            InputManager im = (InputManager) app.getSystemService(Context.INPUT_SERVICE);
            if (on && inputListener == null) {
                inputListener = new InputManager.InputDeviceListener() {
                    @Override public void onInputDeviceAdded(int id) { event("input added: " + describe(id)); }
                    @Override public void onInputDeviceRemoved(int id) { event("input removed: #" + id); }
                    @Override public void onInputDeviceChanged(int id) { event("input changed: " + describe(id)); }
                };
                im.registerInputDeviceListener(inputListener, handler());
            } else if (!on && inputListener != null) {
                im.unregisterInputDeviceListener(inputListener);
                inputListener = null;
            }
        } catch (Throwable t) {
            event("input listener: " + t);
        }
    }

    /** Последние байты MAC скрываем только частично: по ним видно, та ли это машина. */
    private static String mask(String mac) {
        if (mac == null || mac.length() < 8) return String.valueOf(mac);
        return "**:**:**:" + mac.substring(mac.length() - 8);
    }
}
