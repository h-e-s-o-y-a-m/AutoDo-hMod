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
    goto :goto_0

    :sswitch_0
    const-string v1, "crash"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x5

    goto :goto_1

    :sswitch_1
    const-string v1, "exit"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto :goto_1

    :sswitch_2
    const-string v1, "yes"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x2

    goto :goto_1

    :sswitch_3
    const-string v1, "no"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x3

    goto :goto_1

    :sswitch_4
    const-string v1, "img_saved"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x4

    goto :goto_1

    :sswitch_5
    const-string v1, "exit_q"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_1

    :goto_0
    const/4 v1, -0x1

    :goto_1
    packed-switch v1, :pswitch_data_0

    .line 18
    return-object p0

    .line 17
    :pswitch_0
    if-eqz v0, :cond_1

    const-string p0, "\u041f\u0440\u043e\u0438\u0437\u043e\u0448\u043b\u0430 \u043e\u0448\u0438\u0431\u043a\u0430, \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0435 \u0431\u0443\u0434\u0435\u0442 \u043f\u0435\u0440\u0435\u0437\u0430\u043f\u0443\u0449\u0435\u043d\u043e"

    goto :goto_2

    :cond_1
    const-string p0, "Something went wrong. The app will restart"

    :goto_2
    return-object p0

    .line 16
    :pswitch_1
    if-eqz v0, :cond_2

    const-string p0, "\u0418\u0437\u043e\u0431\u0440\u0430\u0436\u0435\u043d\u0438\u0435 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u043e \u0432 \u0433\u0430\u043b\u0435\u0440\u0435\u044e"

    goto :goto_3

    :cond_2
    const-string p0, "Image saved to gallery"

    :goto_3
    return-object p0

    .line 15
    :pswitch_2
    if-eqz v0, :cond_3

    const-string p0, "\u041d\u0435\u0442"

    goto :goto_4

    :cond_3
    const-string p0, "No"

    :goto_4
    return-object p0

    .line 14
    :pswitch_3
    if-eqz v0, :cond_4

    const-string p0, "\u0414\u0430"

    goto :goto_5

    :cond_4
    const-string p0, "Yes"

    :goto_5
    return-object p0

    .line 13
    :pswitch_4
    if-eqz v0, :cond_5

    const-string p0, "\u0417\u0430\u043a\u0440\u044b\u0442\u044c \u0441\u0442\u0440\u0430\u043d\u0438\u0446\u0443?"

    goto :goto_6

    :cond_5
    const-string p0, "Close this page?"

    :goto_6
    return-object p0

    .line 12
    :pswitch_5
    if-eqz v0, :cond_6

    const-string p0, "\u0412\u044b\u0445\u043e\u0434"

    goto :goto_7

    :cond_6
    const-string p0, "Exit"

    :goto_7
    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x4cda0a70 -> :sswitch_5
        -0x3cdb4f5 -> :sswitch_4
        0xdc1 -> :sswitch_3
        0x1d2e7 -> :sswitch_2
        0x2fb91e -> :sswitch_1
        0x5a863a7 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
