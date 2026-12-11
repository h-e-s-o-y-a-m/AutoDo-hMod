package com.igrs.fix;

import android.media.MediaFormat;
import android.os.Build;

/**
 * Настройки кодировщика H.264/HEVC на низкую задержку для трансляции экрана.
 * Вызывается сразу после MediaFormat.createVideoFormat в обоих EncodeThread.
 */
public final class EncoderTuning {
    private EncoderTuning() {}

    public static void apply(MediaFormat f) {
        if (f == null) return;
        try {
            // 0 = realtime: кодек получает приоритет как для видеозвонка
            f.setInteger(MediaFormat.KEY_PRIORITY, 0);
            if (Build.VERSION.SDK_INT >= 29) {
                // B-кадры добавляют задержку на переупорядочивание
                f.setInteger(MediaFormat.KEY_MAX_B_FRAMES, 0);
            }
            if (Build.VERSION.SDK_INT >= 30) {
                // не копить кадры внутри кодека: выдавать каждый сразу
                f.setInteger(MediaFormat.KEY_LATENCY, 1);
            }
        } catch (Throwable ignored) {
            // кодек просто проигнорирует отсутствующие ключи
        }
    }
}
