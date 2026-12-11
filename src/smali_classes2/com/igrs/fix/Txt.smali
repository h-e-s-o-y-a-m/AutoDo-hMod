.class public final Lcom/igrs/fix/Txt;
.super Ljava/lang/Object;
.source "Txt.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static t(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 10
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ru"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 11
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_0

    :cond_0
    goto/16 :goto_0

    :sswitch_0
    const-string v1, "wifi_touch_hint"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x12

    goto/16 :goto_1

    :sswitch_1
    const-string v1, "ch_name"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x6

    goto/16 :goto_1

    :sswitch_2
    const-string v1, "ch_desc"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x7

    goto/16 :goto_1

    :sswitch_3
    const-string v1, "disconnect"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0xa

    goto/16 :goto_1

    :sswitch_4
    const-string v1, "wifi_touch"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0xf

    goto/16 :goto_1

    :sswitch_5
    const-string v1, "wifi_touch_v"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x11

    goto/16 :goto_1

    :sswitch_6
    const-string v1, "debug"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0xb

    goto/16 :goto_1

    :sswitch_7
    const-string v1, "crash"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x5

    goto/16 :goto_1

    :sswitch_8
    const-string v1, "mbit"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0xd

    goto/16 :goto_1

    :sswitch_9
    const-string v1, "exit"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto :goto_1

    :sswitch_a
    const-string v1, "yes"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x2

    goto :goto_1

    :sswitch_b
    const-string v1, "no"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x3

    goto :goto_1

    :sswitch_c
    const-string v1, "img_saved"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x4

    goto :goto_1

    :sswitch_d
    const-string v1, "car_waiting"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x9

    goto :goto_1

    :sswitch_e
    const-string v1, "car_connected"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x8

    goto :goto_1

    :sswitch_f
    const-string v1, "tile_label"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0xe

    goto :goto_1

    :sswitch_10
    const-string v1, "exit_q"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_1

    :sswitch_11
    const-string v1, "wifi_touch_off"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x10

    goto :goto_1

    :sswitch_12
    const-string v1, "stats_fps"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0xc

    goto :goto_1

    :goto_0
    const/4 v1, -0x1

    :goto_1
    packed-switch v1, :pswitch_data_0

    .line 31
    return-object p0

    .line 30
    :pswitch_0
    if-eqz v0, :cond_1

    const-string p0, "\u041f\u0440\u0438\u043c\u0435\u043d\u0438\u0442\u0441\u044f \u043f\u0440\u0438 \u0441\u043b\u0435\u0434\u0443\u044e\u0449\u0435\u043c \u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u0438. \u0415\u0441\u043b\u0438 \u043c\u0430\u0448\u0438\u043d\u0430 \u043d\u0435 \u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0430\u0435\u0442\u0441\u044f, \u0432\u044b\u043a\u043b\u044e\u0447\u0438\u0442\u0435"

    goto :goto_2

    :cond_1
    const-string p0, "Applies on next connection. If the car won\'t connect, turn it off"

    :goto_2
    return-object p0

    .line 29
    :pswitch_1
    if-eqz v0, :cond_2

    const-string p0, "\u0412\u0430\u0440\u0438\u0430\u043d\u0442 "

    goto :goto_3

    :cond_2
    const-string p0, "Variant "

    :goto_3
    return-object p0

    .line 28
    :pswitch_2
    if-eqz v0, :cond_3

    const-string p0, "\u0412\u044b\u043a\u043b\u044e\u0447\u0435\u043d\u043e"

    goto :goto_4

    :cond_3
    const-string p0, "Off"

    :goto_4
    return-object p0

    .line 27
    :pswitch_3
    if-eqz v0, :cond_4

    const-string p0, "\u041a\u0430\u0441\u0430\u043d\u0438\u044f \u043f\u043e Wi-Fi (\u044d\u043a\u0441\u043f\u0435\u0440\u0438\u043c\u0435\u043d\u0442)"

    goto :goto_5

    :cond_4
    const-string p0, "Touch over Wi-Fi (experiment)"

    :goto_5
    return-object p0

    .line 26
    :pswitch_4
    const-string p0, "AutoDo hMod"

    return-object p0

    .line 25
    :pswitch_5
    if-eqz v0, :cond_5

    const-string p0, "\u041c\u0431\u0438\u0442/\u0441"

    goto :goto_6

    :cond_5
    const-string p0, "Mbps"

    :goto_6
    return-object p0

    .line 24
    :pswitch_6
    if-eqz v0, :cond_6

    const-string p0, "\u041a\u0430\u0434\u0440\u044b/\u0441"

    goto :goto_7

    :cond_6
    const-string p0, "FPS"

    :goto_7
    return-object p0

    .line 23
    :pswitch_7
    if-eqz v0, :cond_7

    const-string p0, "\u043e\u0442\u043b\u0430\u0434\u043a\u0430"

    goto :goto_8

    :cond_7
    const-string p0, "debugging"

    :goto_8
    return-object p0

    .line 22
    :pswitch_8
    if-eqz v0, :cond_8

    const-string p0, "\u041e\u0442\u043a\u043b\u044e\u0447\u0438\u0442\u044c"

    goto :goto_9

    :cond_8
    const-string p0, "Disconnect"

    :goto_9
    return-object p0

    .line 21
    :pswitch_9
    if-eqz v0, :cond_9

    const-string p0, "\u0416\u0434\u0451\u0442 \u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u044f \u043c\u0430\u0448\u0438\u043d\u044b"

    goto :goto_a

    :cond_9
    const-string p0, "Waiting for the car"

    :goto_a
    return-object p0

    .line 20
    :pswitch_a
    if-eqz v0, :cond_a

    const-string p0, "\u041c\u0430\u0448\u0438\u043d\u0430 \u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0430"

    goto :goto_b

    :cond_a
    const-string p0, "Car connected"

    :goto_b
    return-object p0

    .line 19
    :pswitch_b
    if-eqz v0, :cond_b

    const-string p0, "AutoDo hMod \u0440\u0430\u0431\u043e\u0442\u0430\u0435\u0442 \u0432 \u0444\u043e\u043d\u0435 \u0438 \u0436\u0434\u0451\u0442 \u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u044f \u043c\u0430\u0448\u0438\u043d\u044b"

    goto :goto_c

    :cond_b
    const-string p0, "AutoDo hMod runs in the background and waits for the car"

    :goto_c
    return-object p0

    .line 18
    :pswitch_c
    if-eqz v0, :cond_c

    const-string p0, "\u0421\u0432\u044f\u0437\u044c \u0441 \u043c\u0430\u0448\u0438\u043d\u043e\u0439"

    goto :goto_d

    :cond_c
    const-string p0, "Car connection"

    :goto_d
    return-object p0

    .line 17
    :pswitch_d
    if-eqz v0, :cond_d

    const-string p0, "\u041f\u0440\u043e\u0438\u0437\u043e\u0448\u043b\u0430 \u043e\u0448\u0438\u0431\u043a\u0430, \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0435 \u0431\u0443\u0434\u0435\u0442 \u043f\u0435\u0440\u0435\u0437\u0430\u043f\u0443\u0449\u0435\u043d\u043e"

    goto :goto_e

    :cond_d
    const-string p0, "Something went wrong. The app will restart"

    :goto_e
    return-object p0

    .line 16
    :pswitch_e
    if-eqz v0, :cond_e

    const-string p0, "\u0418\u0437\u043e\u0431\u0440\u0430\u0436\u0435\u043d\u0438\u0435 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u043e \u0432 \u0433\u0430\u043b\u0435\u0440\u0435\u044e"

    goto :goto_f

    :cond_e
    const-string p0, "Image saved to gallery"

    :goto_f
    return-object p0

    .line 15
    :pswitch_f
    if-eqz v0, :cond_f

    const-string p0, "\u041d\u0435\u0442"

    goto :goto_10

    :cond_f
    const-string p0, "No"

    :goto_10
    return-object p0

    .line 14
    :pswitch_10
    if-eqz v0, :cond_10

    const-string p0, "\u0414\u0430"

    goto :goto_11

    :cond_10
    const-string p0, "Yes"

    :goto_11
    return-object p0

    .line 13
    :pswitch_11
    if-eqz v0, :cond_11

    const-string p0, "\u0417\u0430\u043a\u0440\u044b\u0442\u044c \u0441\u0442\u0440\u0430\u043d\u0438\u0446\u0443?"

    goto :goto_12

    :cond_11
    const-string p0, "Close this page?"

    :goto_12
    return-object p0

    .line 12
    :pswitch_12
    if-eqz v0, :cond_12

    const-string p0, "\u0412\u044b\u0445\u043e\u0434"

    goto :goto_13

    :cond_12
    const-string p0, "Exit"

    :goto_13
    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x7b89e6b7 -> :sswitch_12
        -0x4e9f683b -> :sswitch_11
        -0x4cda0a70 -> :sswitch_10
        -0x249705dd -> :sswitch_f
        -0x6724ba2 -> :sswitch_e
        -0x628571e -> :sswitch_d
        -0x3cdb4f5 -> :sswitch_c
        0xdc1 -> :sswitch_b
        0x1d2e7 -> :sswitch_a
        0x2fb91e -> :sswitch_9
        0x330980 -> :sswitch_8
        0x5a863a7 -> :sswitch_7
        0x5b09653 -> :sswitch_6
        0x13a1884c -> :sswitch_5
        0x1d0e8d95 -> :sswitch_4
        0x1f9d589c -> :sswitch_3
        0x2beaa22b -> :sswitch_2
        0x2bef1e25 -> :sswitch_1
        0x7aaf3ef1 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
