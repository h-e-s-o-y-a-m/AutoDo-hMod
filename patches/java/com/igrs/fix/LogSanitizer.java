package com.igrs.fix;

import java.util.regex.Pattern;

/**
 * Маскирует секреты в строках логов до того, как они попадут в logcat и в файлы
 * Android/data/<пакет>/files/Logs (их пакуют в архив при отправке отзыва).
 *
 * Вызывается в начале каждого метода com.igrs.common.L вида (String tag, String msg).
 */
public final class LogSanitizer {
    // "password":"1234" и "pwd":"1234" в JSON-командах машине (cmd 0, cmd 18)
    private static final Pattern JSON_SECRET =
            Pattern.compile("(\"(?:password|pwd|passwd)\"\\s*:\\s*\")[^\"]*(\")", Pattern.CASE_INSENSITIVE);
    // pwdKey=ABCD и password=... в строках вида key=value (ApManager и др.)
    private static final Pattern KV_SECRET =
            Pattern.compile("((?:pwdKey|password|pwd|passwd)\\s*[=:]\\s*)[^\\s,\"}]+", Pattern.CASE_INSENSITIVE);

    private LogSanitizer() {
    }

    public static String clean(String msg) {
        if (msg == null || msg.isEmpty()) {
            return msg;
        }
        // Быстрый выход: большинство строк секретов не содержат.
        String lower = msg.toLowerCase();
        if (lower.indexOf("pw") < 0 && lower.indexOf("pass") < 0) {
            return msg;
        }
        try {
            String s = JSON_SECRET.matcher(msg).replaceAll("$1***$2");
            return KV_SECRET.matcher(s).replaceAll("$1***");
        } catch (Throwable t) {
            return msg;
        }
    }
}
