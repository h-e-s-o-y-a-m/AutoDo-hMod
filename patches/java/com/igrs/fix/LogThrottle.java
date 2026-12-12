package com.igrs.fix;

import java.util.HashMap;

/**
 * Не пишет в журнал одно и то же по многу раз в секунду.
 *
 * Машина присылает свои данные (cmd 3857) 3–4 раза в секунду, и на каждую посылку
 * оригинал пишет 6–8 строк — 18–46 МБ журнала в час. Для перечисленных ниже шумных
 * строк повтор с тем же текстом пишется не чаще раза в минуту, с пометкой, сколько
 * повторов пропущено. Изменившийся текст пишется сразу. Остальные строки не трогаются.
 */
public final class LogThrottle {
    private static final long REPEAT_MS = 60_000;
    private static final int MAX_KEYS = 200;

    private static final String[] NOISY = {
            "\"cmd\":3857", "cmd:3857", "gear_show=", "changeLanguage",
            "ORIENTATION_PORTRAIT", "ORIENTATION_LANDSCAPE",
            "SystemEvent code=10005", "checkState()", "btnState->", "event code:10005",
    };

    private static final class Seen {
        String msg;
        long at;
        int skipped;
    }

    private static final HashMap<String, Seen> SEEN = new HashMap<>();

    private LogThrottle() {}

    /** Из L.d/e/i/v/w: null — строку не писать, иначе — что писать. */
    public static String filter(String tag, String msg) {
        if (msg == null || !noisy(msg)) return msg;
        int brace = msg.indexOf('{');
        String key = tag + '|' + (brace > 0 ? msg.substring(0, brace) : msg);
        long now = System.currentTimeMillis();
        synchronized (SEEN) {
            Seen s = SEEN.get(key);
            if (s == null) {
                if (SEEN.size() >= MAX_KEYS) SEEN.clear();
                s = new Seen();
                SEEN.put(key, s);
            } else if (msg.equals(s.msg) && now - s.at < REPEAT_MS) {
                s.skipped++;
                return null;
            }
            int skipped = s.skipped;
            s.msg = msg;
            s.at = now;
            s.skipped = 0;
            return skipped > 0 ? msg + " [до этого пропущено одинаковых строк: " + skipped + "]" : msg;
        }
    }

    private static boolean noisy(String msg) {
        for (String n : NOISY) if (msg.contains(n)) return true;
        return false;
    }
}
