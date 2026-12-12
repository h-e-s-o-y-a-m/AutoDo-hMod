package com.igrs.fix;

/**
 * Что не нужно делать, пока машина подключена.
 *
 * Оригинал во время сессии каждые 30 с запускал поиск машин по BLE и каждые 10 с — поиск
 * служб Wi-Fi Direct (последний на Honor всегда завершался ошибкой). Оба поиска делят
 * радио 2,4 ГГц с каналом до машины. Когда сессия заканчивается, планировщик DiscoverService
 * (тик раз в 5 с) снова их запускает.
 *
 * Ещё оригинал при закрытии главного окна обрывал сессию, даже если окно закрыла система
 * или его смахнули из недавних. Теперь сессия остаётся жить в фоновой службе; отключиться
 * можно кнопкой «Отключить» в уведомлении или на главном экране.
 */
public final class SessionQuiet {
    private static volatile boolean scanPausedLogged;

    private SessionQuiet() {}

    /** Из DiscoverService.startScan: true — не искать. */
    public static boolean blockBleScan() {
        boolean c = ServiceForeground.isConnected();
        if (c && !scanPausedLogged) {
            scanPausedLogged = true;
            DebugLog.event("поиск машин по BLE и Wi-Fi Direct на паузе до конца сессии");
        } else if (!c) {
            scanPausedLogged = false;
        }
        return c;
    }

    /** Из P2pServiceManager.discoverServices: true — не искать. */
    public static boolean blockP2pServices() {
        return ServiceForeground.isConnected();
    }

    /** Из MainActivity.onDestroy: true — машина подключена, сессию и службы не трогать. */
    public static boolean keepOnMainDestroy() {
        if (!ServiceForeground.isConnected()) return false;
        DebugLog.event("главное окно закрыто, сессия продолжается в фоне");
        return true;
    }
}
