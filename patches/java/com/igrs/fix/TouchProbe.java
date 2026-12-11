package com.igrs.fix;

import com.igrs.common.L;

/**
 * Диагностика: машина может присылать по TCP пакеты касаний (тип 68, TYPY_TOUCH),
 * а исходное приложение их молча выбрасывает. Пишем в лог первые пакеты сессии,
 * чтобы по логу из машины понять их формат. Поведение приложения не меняется.
 */
public final class TouchProbe {
    private TouchProbe() {}

    private static final int MAX_LOGGED = 30;
    private static volatile int logged;
    private static volatile long total;

    public static void onPacket(byte type, byte[] data) {
        try {
            if (type != 68) return;
            total++;
            if (DebugLog.isEnabled()) {
                DebugLog.event("TYPY_TOUCH #" + total + " len=" + (data == null ? -1 : data.length) + " " + hex(data, 64));
                return;
            }
            if (logged >= MAX_LOGGED) {
                if (total % 500 == 0) L.i("hmod_touch", "TYPY_TOUCH всего пакетов: " + total);
                return;
            }
            logged++;
            L.i("hmod_touch", "TYPY_TOUCH #" + total + " len=" + (data == null ? -1 : data.length) + " " + hex(data, 48));
        } catch (Throwable ignored) {
        }
    }

    /** Новая TCP-сессия: снова пишем первые пакеты. */
    public static void reset() {
        logged = 0;
        total = 0;
    }

    static String hex(byte[] b, int max) {
        if (b == null) return "";
        StringBuilder sb = new StringBuilder();
        int n = Math.min(b.length, max);
        for (int i = 0; i < n; i++) {
            if (i > 0) sb.append(' ');
            sb.append(Character.forDigit((b[i] >> 4) & 0xf, 16)).append(Character.forDigit(b[i] & 0xf, 16));
        }
        if (b.length > max) sb.append(" …");
        return sb.toString();
    }
}
