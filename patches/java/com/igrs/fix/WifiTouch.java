package com.igrs.fix;

import android.content.Context;
import android.view.View;
import android.widget.TextView;
import android.widget.Toast;

/**
 * Эксперимент «Касания по Wi-Fi». На части телефонов Bluetooth-управление от машины
 * (машина как клавиатура/мышь) не держится. В протоколе есть пакет касания по TCP (тип 68),
 * но машина его не шлёт при controlType 2 (касание) и 3 (мышь). Здесь можно отправить
 * машине другое значение controlType и посмотреть в журнале отладки (TouchProbe), придут ли касания.
 * По умолчанию выключено: тогда уходит значение из «Способа управления», как в оригинале.
 */
public final class WifiTouch {
    private WifiTouch() {}

    private static final String KEY = "wifi_touch";
    /** -1 — выключено; иначе значение controlType, которое уйдёт машине. Порядок переключения. */
    private static final int[] STEPS = {-1, 1, 0, 4};

    private static Context app;

    static int value(Context c) {
        return c.getSharedPreferences("hmod", 0).getInt(KEY, -1);
    }

    /** Из NettyClient при сборке cmd 0: подмена controlType, если эксперимент включён. */
    public static int controlType(int orig) {
        try {
            Context c = app != null ? app : com.igrs.freelink.MyApplication.getInstance();
            if (c == null) return orig;
            int v = value(c);
            if (v < 0) return orig;
            DebugLog.event("Касания по Wi-Fi: controlType " + orig + " → " + v);
            return v;
        } catch (Throwable t) {
            return orig;
        }
    }

    static String label(Context c) {
        int v = value(c);
        return v < 0 ? Txt.t("wifi_touch_off") : Txt.t("wifi_touch_v") + v;
    }

    static final class Click implements View.OnClickListener {
        final Context c; final TextView value;
        Click(Context c, TextView value) { this.c = c; this.value = value; app = c.getApplicationContext(); }

        @Override public void onClick(View v) {
            int cur = value(c), next = STEPS[0];
            for (int i = 0; i < STEPS.length; i++) if (STEPS[i] == cur) { next = STEPS[(i + 1) % STEPS.length]; break; }
            c.getSharedPreferences("hmod", 0).edit().putInt(KEY, next).apply();
            value.setText(label(c));
            if (next >= 0) Toast.makeText(c, Txt.t("wifi_touch_hint"), Toast.LENGTH_LONG).show();
        }
    }
}
