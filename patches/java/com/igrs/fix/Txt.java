package com.igrs.fix;

import java.util.Locale;

/** Тексты для мест, где в оригинале китайская строка зашита в код. Русский при русской системе, иначе английский. */
public final class Txt {
    private Txt() {}

    public static String t(String key) {
        boolean ru = "ru".equals(Locale.getDefault().getLanguage());
        switch (key) {
            case "exit": return ru ? "Выход" : "Exit";
            case "exit_q": return ru ? "Закрыть страницу?" : "Close this page?";
            case "yes": return ru ? "Да" : "Yes";
            case "no": return ru ? "Нет" : "No";
            case "img_saved": return ru ? "Изображение сохранено в галерею" : "Image saved to gallery";
            case "crash": return ru ? "Произошла ошибка, приложение будет перезапущено" : "Something went wrong. The app will restart";
            default: return key;
        }
    }
}
