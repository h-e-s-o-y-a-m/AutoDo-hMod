package com.igrs.fix;

import android.os.Handler;
import android.os.HandlerThread;
import java.io.BufferedWriter;
import java.io.File;
import java.io.FileWriter;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;
import java.util.concurrent.ConcurrentLinkedQueue;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicInteger;

/**
 * Замена L.writeFile: один фоновый писатель вместо нового потока на каждые 10 строк,
 * потокобезопасная очередь вместо ArrayList, форматтер времени без создания на каждую строку.
 * Уровни D и V в файл не пишутся.
 */
public final class LogFile {
    private static final int MAX_QUEUED = 5000;
    private static final long FLUSH_DELAY_MS = 2000;

    private static final ConcurrentLinkedQueue<String> QUEUE = new ConcurrentLinkedQueue<>();
    private static final AtomicInteger QUEUED = new AtomicInteger();
    private static final AtomicBoolean SCHEDULED = new AtomicBoolean();
    private static volatile String dir;
    private static Handler handler;

    private static final ThreadLocal<SimpleDateFormat> LINE_TIME = new ThreadLocal<SimpleDateFormat>() {
        @Override protected SimpleDateFormat initialValue() {
            return new SimpleDateFormat("yyyy-MM-dd HH:mm:ss.SSS", Locale.US);
        }
    };

    private LogFile() {}

    public static void write(String path, String tag, String msg) {
        if (path == null || path.isEmpty() || tag == null) return;
        if (tag.startsWith("D ") || tag.startsWith("V ")) return;
        dir = path;
        QUEUE.add(LINE_TIME.get().format(new Date()) + " " + tag + ":" + msg);
        if (QUEUED.incrementAndGet() > MAX_QUEUED && QUEUE.poll() != null) {
            QUEUED.decrementAndGet();
        }
        if (SCHEDULED.compareAndSet(false, true)) {
            handler().postDelayed(LogFile::flush, FLUSH_DELAY_MS);
        }
    }

    private static synchronized Handler handler() {
        if (handler == null) {
            HandlerThread t = new HandlerThread("hmod-log", android.os.Process.THREAD_PRIORITY_BACKGROUND);
            t.start();
            handler = new Handler(t.getLooper());
        }
        return handler;
    }

    private static void flush() {
        SCHEDULED.set(false);
        String d = dir;
        if (d == null || QUEUE.isEmpty()) return;
        File folder = new File(d);
        if (!folder.exists()) folder.mkdirs();
        String name = new SimpleDateFormat("MMdd_HH", Locale.US).format(new Date()) + ".log";
        try (BufferedWriter w = new BufferedWriter(new FileWriter(new File(folder, name), true))) {
            String line;
            while ((line = QUEUE.peek()) != null) {
                w.write(line);
                w.newLine();
                // из очереди убираем только записанную строку
                if (QUEUE.poll() != null) QUEUED.decrementAndGet();
            }
        } catch (Throwable ignored) {
            // нет доступа к хранилищу — незаписанные строки остаются в очереди до следующей записи в лог
        }
    }

    /** Короткий стек вместо Log.getStackTraceString: исключение, 6 кадров, причина с 3 кадрами. */
    public static String shortTrace(Throwable t) {
        if (t == null) return "";
        StringBuilder sb = new StringBuilder(256);
        appendTrace(sb, t, 6);
        Throwable cause = t.getCause();
        if (cause != null && cause != t) {
            sb.append("Caused by: ");
            appendTrace(sb, cause, 3);
        }
        return sb.toString();
    }

    private static void appendTrace(StringBuilder sb, Throwable t, int frames) {
        sb.append(t).append('\n');
        StackTraceElement[] st = t.getStackTrace();
        int n = Math.min(frames, st.length);
        for (int i = 0; i < n; i++) sb.append("\tat ").append(st[i]).append('\n');
        if (st.length > n) sb.append("\t... ").append(st.length - n).append(" more\n");
    }
}
