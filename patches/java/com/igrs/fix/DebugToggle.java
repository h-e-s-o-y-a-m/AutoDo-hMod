package com.igrs.fix;

import android.app.Activity;
import android.content.Intent;
import android.net.Uri;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Toast;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;

/**
 * «Быстрые настройки», под «Способом управления»:
 * переключатель «Отладка подключения» и строка «Отправить журнал».
 */
public final class DebugToggle {
    private DebugToggle() {}

    public static void attach(Activity a) {
        try {
            int anchorId = id(a, "rlControlType", "id");
            int rowId = id(a, "hmod_debug_row", "layout");
            int shareId = id(a, "hmod_debug_share_row", "layout");
            View anchor = anchorId == 0 ? null : a.findViewById(anchorId);
            if (anchor == null || rowId == 0 || shareId == 0) return;
            ViewGroup parent = (ViewGroup) anchor.getParent();
            int at = parent.indexOfChild(anchor) + 1;

            View row = LayoutInflater.from(a).inflate(rowId, parent, false);
            parent.addView(row, at);
            View sw = row.findViewWithTag("switch");
            sw.setActivated(DebugLog.isEnabled());
            row.setOnClickListener(new Toggle(a, sw));

            View share = LayoutInflater.from(a).inflate(shareId, parent, false);
            parent.addView(share, at + 1);
            share.setOnClickListener(new Share(a));
        } catch (Throwable t) {
            DebugLog.event("DebugToggle: " + t);
        }
    }

    static int id(Activity a, String name, String type) {
        return a.getResources().getIdentifier(name, type, a.getPackageName());
    }

    static String str(Activity a, String name, Object... args) {
        int id = id(a, name, "string");
        return id == 0 ? name : a.getString(id, args);
    }

    static final class Toggle implements View.OnClickListener {
        final Activity a;
        final View sw;

        Toggle(Activity a, View sw) { this.a = a; this.sw = sw; }

        @Override public void onClick(View v) {
            boolean on = !DebugLog.isEnabled();
            DebugLog.setEnabled(on);
            sw.setActivated(on);
            if (on) Toast.makeText(a, str(a, "hmod_debug_on", DebugLog.dirPath()), Toast.LENGTH_LONG).show();
        }
    }

    /** Собирает hmod_debug/ и обычные Logs/ в zip и открывает «Поделиться». */
    static final class Share implements View.OnClickListener, Runnable {
        final Activity a;
        File zip;
        String error;

        Share(Activity a) { this.a = a; }

        @Override public void onClick(View v) {
            v.setEnabled(false);
            final View fv = v;
            new Thread(this, "hmod-zip").start();
            fv.postDelayed(new Enable(fv), 1500);
        }

        @Override public void run() {
            zip = null;
            error = null;
            try {
                File ext = a.getExternalFilesDir(null);
                File out = new File(a.getExternalCacheDir(), "AutoDo-hMod-log-"
                        + new SimpleDateFormat("yyyyMMdd-HHmmss", Locale.US).format(new Date()) + ".zip");
                File[] old = a.getExternalCacheDir().listFiles();
                if (old != null) for (File f : old) if (f.getName().startsWith("AutoDo-hMod-log-")) f.delete();
                int n = 0;
                ZipOutputStream z = new ZipOutputStream(new FileOutputStream(out));
                n += add(z, new File(ext, "hmod_debug"), "hmod_debug/");
                n += add(z, new File(ext, "Logs"), "Logs/");
                z.close();
                if (n == 0) { out.delete(); error = str(a, "hmod_debug_empty"); }
                else zip = out;
            } catch (Throwable t) {
                error = str(a, "hmod_debug_zip_fail") + ": " + t.getMessage();
            }
            new Handler(Looper.getMainLooper()).post(new Done(this));
        }

        static int add(ZipOutputStream z, File dir, String prefix) throws Exception {
            File[] fs = dir.listFiles();
            if (fs == null) return 0;
            int n = 0;
            byte[] buf = new byte[64 * 1024];
            for (File f : fs) {
                if (!f.isFile() || f.length() == 0) continue;
                z.putNextEntry(new ZipEntry(prefix + f.getName()));
                FileInputStream in = new FileInputStream(f);
                int r;
                while ((r = in.read(buf)) > 0) z.write(buf, 0, r);
                in.close();
                z.closeEntry();
                n++;
            }
            return n;
        }
    }

    static final class Done implements Runnable {
        final Share s;
        Done(Share s) { this.s = s; }

        @Override public void run() {
            Activity a = s.a;
            if (a.isFinishing()) return;
            if (s.zip == null) {
                Toast.makeText(a, s.error, Toast.LENGTH_LONG).show();
                return;
            }
            try {
                Uri uri = androidx.core.content.FileProvider.getUriForFile(a, a.getPackageName() + ".fileProvider", s.zip);
                Intent send = new Intent(Intent.ACTION_SEND)
                        .setType("application/zip")
                        .putExtra(Intent.EXTRA_STREAM, uri)
                        .putExtra(Intent.EXTRA_SUBJECT, "AutoDo hMod log " + Build.MODEL)
                        .addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
                a.startActivity(Intent.createChooser(send, str(a, "hmod_debug_share")));
            } catch (Throwable t) {
                Toast.makeText(a, str(a, "hmod_debug_zip_fail") + ": " + t.getMessage(), Toast.LENGTH_LONG).show();
            }
        }
    }

    static final class Enable implements Runnable {
        final View v;
        Enable(View v) { this.v = v; }
        @Override public void run() { v.setEnabled(true); }
    }
}
