package com.igrs.fix;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Intent;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.widget.Toast;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.Locale;

/**
 * «Обновление версии» в «О приложении»: вместо сервера исходного разработчика
 * смотрим последний релиз в нашем репозитории на GitHub.
 * Если API недоступно (нет сети или репозиторий приватный), открываем страницу релизов в браузере.
 */
public final class Updater {
    private Updater() {}

    static final String REPO = "h-e-s-o-y-a-m/AutoDo-hMod";
    static final String RELEASES_PAGE = "https://github.com/" + REPO + "/releases";
    static final String API_LATEST = "https://api.github.com/repos/" + REPO + "/releases/latest";

    public static void check(final Activity a) {
        toast(a, ru() ? "Проверяю обновления…" : "Checking for updates…");
        new Thread(new Fetch(a, false), "hmod-update").start();
    }

    private static final long DAY_MS = 24L * 60 * 60 * 1000;

    /** При запуске главного экрана: не чаще раза в сутки, молча; диалог только если есть новая версия. */
    public static void autoCheck(Activity a) {
        try {
            android.content.SharedPreferences p = a.getSharedPreferences("hmod", 0);
            long now = System.currentTimeMillis();
            if (now - p.getLong("update_checked", 0) < DAY_MS) return;
            p.edit().putLong("update_checked", now).apply();
            new Thread(new Fetch(a, true), "hmod-update").start();
        } catch (Throwable ignored) {
        }
    }

    /** Фоновый запрос к GitHub API; результат отдаётся в главный поток. */
    static final class Fetch implements Runnable {
        final Activity a;
        final boolean quiet;
        String tag, url, notes;

        Fetch(Activity a, boolean quiet) { this.a = a; this.quiet = quiet; }

        @Override public void run() {
            try {
                HttpURLConnection c = (HttpURLConnection) new URL(API_LATEST).openConnection();
                c.setConnectTimeout(8000);
                c.setReadTimeout(8000);
                c.setRequestProperty("Accept", "application/vnd.github+json");
                c.setRequestProperty("User-Agent", "AutoDo-hMod");
                if (c.getResponseCode() == 200) {
                    JSONObject j = new JSONObject(read(c.getInputStream()));
                    tag = j.optString("tag_name", null);
                    url = j.optString("html_url", RELEASES_PAGE);
                    notes = j.optString("body", "");
                    JSONArray assets = j.optJSONArray("assets");
                    if (assets != null) {
                        for (int i = 0; i < assets.length(); i++) {
                            JSONObject as = assets.getJSONObject(i);
                            if (as.optString("name", "").endsWith(".apk")) {
                                url = as.optString("browser_download_url", url);
                                break;
                            }
                        }
                    }
                }
                c.disconnect();
            } catch (Throwable ignored) {
            }
            new Handler(Looper.getMainLooper()).post(new Deliver(this));
        }
    }

    static final class Deliver implements Runnable {
        final Fetch f;
        Deliver(Fetch f) { this.f = f; }
        @Override public void run() { onResult(f.a, f.tag, f.url, f.notes, f.quiet); }
    }

    static final class OpenOnClick implements android.content.DialogInterface.OnClickListener {
        final Activity a; final String url;
        OpenOnClick(Activity a, String url) { this.a = a; this.url = url; }
        @Override public void onClick(android.content.DialogInterface d, int w) { open(a, url); }
    }

    static void onResult(Activity a, String tag, String url, String notes, boolean quiet) {
        if (a.isFinishing() || a.isDestroyed() || tag == null) {
            // проверка не удалась или результат некому показать: при следующем запуске проверим снова
            if (quiet) forgetDailyCheck(a);
            if (a.isFinishing() || a.isDestroyed()) return;
        }
        if (tag == null) {
            if (!quiet) open(a, RELEASES_PAGE);
            return;
        }
        String current = currentVersion(a);
        if (compare(tag, current) <= 0) {
            if (!quiet) toast(a, (ru() ? "Установлена последняя версия " : "You have the latest version ") + current);
            return;
        }
        String msg = (ru() ? "Сейчас установлена " : "Installed: ") + current
                + (ru() ? ", доступна " : ", available: ") + strip(tag);
        if (notes != null && !notes.trim().isEmpty()) msg += "\n\n" + notes.trim();
        new AlertDialog.Builder(a)
                .setTitle(ru() ? "Доступно обновление" : "Update available")
                .setMessage(msg)
                .setPositiveButton(ru() ? "Скачать" : "Download", new OpenOnClick(a, url))
                .setNegativeButton(ru() ? "Позже" : "Later", null)
                .show();
    }

    static void forgetDailyCheck(Activity a) {
        try {
            a.getApplicationContext().getSharedPreferences("hmod", 0).edit().remove("update_checked").apply();
        } catch (Throwable ignored) {
        }
    }

    public static String currentVersion(Activity a) {
        try {
            return a.getPackageManager().getPackageInfo(a.getPackageName(), 0).versionName;
        } catch (Throwable t) {
            return "0";
        }
    }

    /** Для экрана «О приложении»: номер версии и код версии в скобках, например «1.5.0 (216)». */
    public static String aboutVersion(Activity a) {
        try {
            android.content.pm.PackageInfo pi = a.getPackageManager().getPackageInfo(a.getPackageName(), 0);
            long code = android.os.Build.VERSION.SDK_INT >= 28 ? pi.getLongVersionCode() : pi.versionCode;
            return pi.versionName + " (" + code + ")";
        } catch (Throwable t) {
            return currentVersion(a);
        }
    }

    static String strip(String v) {
        v = v.trim();
        return (v.startsWith("v") || v.startsWith("V")) ? v.substring(1) : v;
    }

    /** Сравнение версий вида 1.4 / v1.4.1 по числовым частям. */
    static int compare(String a, String b) {
        String[] x = strip(a).split("[^0-9]+"), y = strip(b).split("[^0-9]+");
        for (int i = 0; i < Math.max(x.length, y.length); i++) {
            int p = i < x.length ? num(x[i]) : 0, q = i < y.length ? num(y[i]) : 0;
            if (p != q) return p < q ? -1 : 1;
        }
        return 0;
    }

    static int num(String s) {
        try { return s.isEmpty() ? 0 : Integer.parseInt(s); } catch (NumberFormatException e) { return 0; }
    }

    static void open(Activity a, String url) {
        try {
            a.startActivity(new Intent(Intent.ACTION_VIEW, Uri.parse(url)));
        } catch (Throwable t) {
            toast(a, url);
        }
    }

    static void toast(Activity a, String s) {
        Toast.makeText(a.getApplicationContext(), s, Toast.LENGTH_SHORT).show();
    }

    static boolean ru() {
        return "ru".equals(Locale.getDefault().getLanguage());
    }

    static String read(InputStream in) throws Exception {
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        byte[] b = new byte[8192];
        int n;
        while ((n = in.read(b)) > 0) out.write(b, 0, n);
        in.close();
        return out.toString("UTF-8");
    }
}
