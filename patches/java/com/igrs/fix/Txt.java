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
            case "ch_name": return ru ? "Связь с машиной" : "Car connection";
            case "ch_desc": return ru ? "AutoDo hMod работает в фоне и ждёт подключения машины" : "AutoDo hMod runs in the background and waits for the car";
            case "car_connected": return ru ? "Машина подключена" : "Car connected";
            case "car_waiting": return ru ? "Ждёт подключения машины" : "Waiting for the car";
            case "disconnect": return ru ? "Отключить" : "Disconnect";
            case "debug": return ru ? "отладка" : "debugging";
            case "stats_fps": return ru ? "Кадры/с" : "FPS";
            case "mbit": return ru ? "Мбит/с" : "Mbps";
            case "tile_label": return "AutoDo hMod";
            case "wifi_touch": return ru ? "Касания по Wi-Fi (эксперимент)" : "Touch over Wi-Fi (experiment)";
            case "wifi_touch_off": return ru ? "Выключено" : "Off";
            case "wifi_touch_v": return ru ? "Вариант " : "Variant ";
            case "wifi_touch_hint": return ru ? "Применится при следующем подключении. Если машина не подключается, выключите" : "Applies on next connection. If the car won't connect, turn it off";
            default: return key;
        }
    }
}
