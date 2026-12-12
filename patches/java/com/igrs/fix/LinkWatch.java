package com.igrs.fix;

import io.netty.channel.ChannelHandlerContext;
import io.netty.handler.timeout.IdleState;
import io.netty.handler.timeout.IdleStateEvent;

/**
 * Быстрее замечает зависший канал Wi-Fi Direct.
 *
 * Netty шлёт WRITER_IDLE, если 2,5 с не завершилась ни одна запись. В рабочей сессии видео
 * или контрольный пакет уходят постоянно, и событие приходит максимум один раз подряд.
 * Если записи не проходят 7,5 с (три события подряд), канал считаем мёртвым и закрываем:
 * дальше срабатывает обычное переподключение. Без этого оригинал ждал ~20 с, пока система
 * сама не оборвёт TCP, а на экране машины всё это время висела застывшая картинка.
 * Сообщения протокола не меняются: закрытие канала — тот же путь, что и при ошибке записи.
 */
public final class LinkWatch {
    private static final int MAX_IDLE_IN_ROW = 3;

    private static Object ctxSeen;
    private static int inRow;

    private LinkWatch() {}

    /** Из NettyClient$SimpleClientHandler.userEventTriggered, до отправки контрольного пакета. */
    public static synchronized void onIdle(ChannelHandlerContext ctx, Object evt) {
        try {
            if (!(evt instanceof IdleStateEvent)) return;
            IdleStateEvent e = (IdleStateEvent) evt;
            if (e.state() != IdleState.WRITER_IDLE) return;
            if (e.isFirst() || ctx != ctxSeen) {
                ctxSeen = ctx;
                inRow = 1;
                return;
            }
            inRow++;
            if (inRow == MAX_IDLE_IN_ROW) {
                DebugLog.event("канал не принимает данные " + (inRow * 2.5) + " с — закрываю и переподключаюсь");
                ctx.channel().close();
            }
        } catch (Throwable ignored) {
        }
    }
}
