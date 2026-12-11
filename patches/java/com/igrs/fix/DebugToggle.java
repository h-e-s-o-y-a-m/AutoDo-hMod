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
import android.widget.TextView;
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

            int themeId = id(a, "hmod_theme_row", "layout");
            if (themeId != 0) {
                View theme = LayoutInflater.from(a).inflate(themeId, parent, false);
                parent.addView(theme, at++);
                TextView value = (TextView) theme.findViewWithTag("value");
                value.setText(themeName(a, Ui.themeMode(a)));
                theme.setOnClickListener(new ThemeClick(a));
            }

            if (themeId != 0) {
                View wt = LayoutInflater.from(a).inflate(themeId, parent, false);
                parent.addView(wt, at++);
                ((TextView) wt.findViewWithTag("title")).setText(Txt.t("wifi_touch"));
                TextView wv = (TextView) wt.findViewWithTag("value");
                wv.setText(WifiTouch.label(a));
                wt.setOnClickListener(new WifiTouch.Click(a, wv));
            }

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

    static String themeName(Activity a, int m) {
        return str(a, m == 1 ? "hmod_theme_light" : m == 2 ? "hmod_theme_dark" : "hmod_theme_system");
    }

    /** Окно выбора темы в стиле диалогов приложения: три строки с галочкой, «Отмена» и «Подтвердить». */
    static final class ThemeClick implements View.OnClickListener {
        final Activity a;
        ThemeClick(Activity a) { this.a = a; }

        @Override public void onClick(View v) {
            int layout = id(a, "hmod_theme_dialog", "layout");
            int style = id(a, "dialog", "style");
            if (layout == 0) return;
            final android.app.Dialog d = style == 0 ? new android.app.Dialog(a) : new android.app.Dialog(a, style);
            final View root = LayoutInflater.from(a).inflate(layout, null);
            d.setContentView(root);
            final int[] selected = {Ui.themeMode(a)};
            for (int i = 0; i < 3; i++) root.findViewWithTag("row" + i).setOnClickListener(new Row(root, selected, i));
            mark(root, selected[0]);
            root.findViewWithTag("cancel").setOnClickListener(new Confirm(a, d, null));
            root.findViewWithTag("confirm").setOnClickListener(new Confirm(a, d, selected));
            d.show();
            if (d.getWindow() != null) {
                int w = (int) (a.getResources().getDisplayMetrics().widthPixels * 0.84f);
                d.getWindow().setLayout(w, android.view.ViewGroup.LayoutParams.WRAP_CONTENT);
            }
        }

        static final class Row implements View.OnClickListener {
            final View root; final int[] selected; final int idx;
            Row(View root, int[] selected, int idx) { this.root = root; this.selected = selected; this.idx = idx; }
            @Override public void onClick(View r) { selected[0] = idx; mark(root, idx); }
        }

        /** selected == null — «Отмена». */
        static final class Confirm implements View.OnClickListener {
            final Activity a; final android.app.Dialog d; final int[] selected;
            Confirm(Activity a, android.app.Dialog d, int[] selected) { this.a = a; this.d = d; this.selected = selected; }
            @Override public void onClick(View c) {
                d.dismiss();
                if (selected == null || selected[0] == Ui.themeMode(a)) return;
                Ui.setThemeMode(a, selected[0]);
                a.recreate();
            }
        }

        static void mark(View root, int idx) {
            for (int i = 0; i < 3; i++) {
                View c = root.findViewWithTag("check" + i);
                if (c != null) c.setVisibility(i == idx ? View.VISIBLE : View.INVISIBLE);
            }
        }
    }

    static final class Toggle implements View.OnClickListener {
        final Activity a;
        final View sw;

        Toggle(Activity a, View sw) { this.a = a; this.sw = sw; }

        @Override public void onClick(View v) {
            boolean on = !DebugLog.isEnabled();
            DebugLog.setEnabled(on);
            sw.setActivated(on);
            ServiceForeground.onDebugChanged();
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
                try (ZipOutputStream z = new ZipOutputStream(new FileOutputStream(out))) {
                    n += add(z, new File(ext, "hmod_debug"), "hmod_debug/");
                    n += add(z, new File(ext, "Logs"), "Logs/");
                }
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
            for (File f : fs) {
                if (!f.isFile() || f.length() == 0) continue;
                z.putNextEntry(new ZipEntry(prefix + f.getName()));
                // журналы текстовые: каждую строку пропускаем через маскировку паролей
                // (в logcat-*.log попадают строки мимо L, где маскировки не было)
                try (java.io.BufferedReader in = new java.io.BufferedReader(
                        new java.io.InputStreamReader(new FileInputStream(f), "UTF-8"))) {
                    String line;
                    while ((line = in.readLine()) != null) {
                        z.write((LogSanitizer.clean(line) + "\n").getBytes("UTF-8"));
                    }
                }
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
