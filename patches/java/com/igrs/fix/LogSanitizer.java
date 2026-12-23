package com.igrs.fix;

import java.util.Locale;
import java.util.regex.Pattern;

/**
 * Маскирует секреты в строках логов до того, как они попадут в logcat и в файлы
 * Android/data/<пакет>/files/Logs (их пакуют в архив при отправке отзыва).
 *
 * Вызывается в начале каждого метода com.igrs.common.L вида (String tag, String msg).
 */
public final class LogSanitizer {
    private static final String KEYS = "(?:password|passwd|passphrase|pwd|psd|psk|preSharedKey)";
    // "password":"1234" в JSON-командах машине (cmd 0, cmd 18), в том числе вложенный JSON с \".
    // Приложение не экранирует кавычки в пароле, поэтому конец значения — кавычка перед , } ] или концом строки.
    private static final Pattern JSON_SECRET = Pattern.compile(
            "(\\\\?\"" + KEYS + "\\\\?\"\\s*:\\s*\\\\?\").*?(\\\\?\"(?=\\s*(?:[,}\\]]|$))|$)",
            Pattern.CASE_INSENSITIVE | Pattern.MULTILINE);
    // "password":1234 — значение без кавычек
    private static final Pattern JSON_BARE = Pattern.compile(
            "(\\\\?\"" + KEYS + "\\\\?\"\\s*:\\s*)[^\\s\\\\\",}\\]]+", Pattern.CASE_INSENSITIVE);
    // pwdKey=ABCD и password=... в строках вида key=value (ApManager и др.)
    private static final Pattern KV_SECRET =
            Pattern.compile("((?:pwdKey|" + KEYS + ")\\s*[=:]\\s*)[^\\s,\"}]+", Pattern.CASE_INSENSITIVE);

    // «Точка доступа»: BaseUtil.connectWifi пишет targetPsd:<пароль Wi-Fi машины> в конце строки
    private static final Pattern WIFI_SECRET = Pattern.compile("(targetPsd:).*", Pattern.CASE_INSENSITIVE);

    // Пароль этой сети — последние 4 байта Bluetooth-адреса машины (ApManager.connect), поэтому
    // адреса тоже секрет. Оставляем последний байт: по нему видно, та ли это машина.
    // От 4 байт подряд: в carMac только хвост адреса. ** и XX — уже частично скрытые адреса.
    private static final Pattern MAC = Pattern.compile(
            "(?<![0-9A-Za-z])(?:(?:[0-9A-Fa-f]{2}|\\*\\*|XX):){3,}([0-9A-Fa-f]{2})(?![0-9A-Za-z])");
    // Тот же адрес внутри данных Bluetooth-маяка: сплошной hex, а в ScanRecord — списки байтов и конец UUID
    private static final Pattern HEX_DUMP = Pattern.compile("(?<![0-9A-Za-z])[0-9A-Fa-f]{22,}(?![0-9A-Za-z])");
    private static final Pattern BYTE_LIST = Pattern.compile("\\[-?\\d{1,3}(?:, ?-?\\d{1,3}){3,}\\]");
    private static final Pattern UUID_TAIL = Pattern.compile("(-[0-9A-Fa-f]{4}-)[0-9A-Fa-f]{12}(?![0-9A-Za-z])");

    private LogSanitizer() {
    }

    public static String clean(String msg) {
        if (msg == null || msg.isEmpty()) {
            return msg;
        }
        try {
            String s = msg;
            // Быстрая проверка: большинство строк паролей не содержат.
            String lower = msg.toLowerCase(Locale.ROOT);
            if (lower.contains("pw") || lower.contains("pass") || lower.contains("psd")
                    || lower.contains("psk") || lower.contains("presharedkey")) {
                s = JSON_SECRET.matcher(s).replaceAll("$1***$2");
                s = JSON_BARE.matcher(s).replaceAll("$1***");
                s = WIFI_SECRET.matcher(s).replaceAll("$1***");
                s = KV_SECRET.matcher(s).replaceAll("$1***");
            }
            if (s.indexOf(':') >= 0) s = MAC.matcher(s).replaceAll("**:**:**:**:**:$1");
            if (s.length() >= 22) s = HEX_DUMP.matcher(s).replaceAll("<hex>");
            if (s.contains("ScanRecord")) {
                s = BYTE_LIST.matcher(s).replaceAll("[***]");
                s = UUID_TAIL.matcher(s).replaceAll("$1***");
            }
            return s;
        } catch (Throwable t) {
            return msg;
        }
    }
}
