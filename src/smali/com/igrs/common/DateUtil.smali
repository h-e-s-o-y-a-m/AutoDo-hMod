.class public final Lcom/igrs/common/DateUtil;
.super Ljava/lang/Object;
.source "DateUtil.java"


# static fields
.field public static final DEFAULT_DATE_TIME_FORMAT:Ljava/lang/String; = "yyyy-MM-dd HH:mm:ss"

.field public static final DEFAULT_FORMAT_DATE:Ljava/lang/String; = "yyyy-MM-dd"

.field public static final DEFAULT_FORMAT_TIME:Ljava/lang/String; = "HH:mm:ss"

.field public static final defaultDateFormat:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/text/SimpleDateFormat;",
            ">;"
        }
    .end annotation
.end field

.field public static final defaultDateTimeFormat:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/text/SimpleDateFormat;",
            ">;"
        }
    .end annotation
.end field

.field public static final defaultTimeFormat:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/text/SimpleDateFormat;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 37
    new-instance v0, Lcom/igrs/common/DateUtil$1;

    invoke-direct {v0}, Lcom/igrs/common/DateUtil$1;-><init>()V

    sput-object v0, Lcom/igrs/common/DateUtil;->defaultDateTimeFormat:Ljava/lang/ThreadLocal;

    .line 49
    new-instance v0, Lcom/igrs/common/DateUtil$2;

    invoke-direct {v0}, Lcom/igrs/common/DateUtil$2;-><init>()V

    sput-object v0, Lcom/igrs/common/DateUtil;->defaultDateFormat:Ljava/lang/ThreadLocal;

    .line 61
    new-instance v0, Lcom/igrs/common/DateUtil$3;

    invoke-direct {v0}, Lcom/igrs/common/DateUtil$3;-><init>()V

    sput-object v0, Lcom/igrs/common/DateUtil;->defaultTimeFormat:Ljava/lang/ThreadLocal;

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "\uffe3 3\uffe3"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static dateFormat(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 156
    new-instance v0, Ljava/text/SimpleDateFormat;

    invoke-direct {v0, p1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 157
    invoke-static {p0}, Ljava/sql/Date;->valueOf(Ljava/lang/String;)Ljava/sql/Date;

    move-result-object p0

    .line 158
    invoke-static {p0, v0}, Lcom/igrs/common/DateUtil;->dateSimpleFormat(Ljava/util/Date;Ljava/text/SimpleDateFormat;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static dateFormat(Ljava/util/Date;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 169
    new-instance v0, Ljava/text/SimpleDateFormat;

    invoke-direct {v0, p1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 170
    invoke-static {p0, v0}, Lcom/igrs/common/DateUtil;->dateSimpleFormat(Ljava/util/Date;Ljava/text/SimpleDateFormat;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static dateSimpleFormat(Ljava/util/Date;Ljava/text/SimpleDateFormat;)Ljava/lang/String;
    .locals 0

    if-nez p1, :cond_0

    .line 184
    sget-object p1, Lcom/igrs/common/DateUtil;->defaultDateTimeFormat:Ljava/lang/ThreadLocal;

    invoke-virtual {p1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/text/SimpleDateFormat;

    :cond_0
    if-nez p0, :cond_1

    const-string p0, ""

    goto :goto_0

    .line 185
    :cond_1
    invoke-virtual {p1, p0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public static get24HourDifferenceMillis()J
    .locals 4

    .line 433
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    const/16 v1, 0xb

    const/16 v2, 0x18

    .line 435
    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->set(II)V

    const/16 v1, 0xc

    const/4 v2, 0x0

    .line 436
    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->set(II)V

    const/16 v1, 0xd

    .line 437
    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->set(II)V

    const/16 v1, 0xe

    .line 438
    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->set(II)V

    .line 440
    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v0, v2

    return-wide v0
.end method

.method public static get24HourDifferenceMinutes()J
    .locals 4

    .line 444
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    const/16 v1, 0xb

    const/16 v2, 0x18

    .line 446
    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->set(II)V

    const/16 v1, 0xc

    const/4 v2, 0x0

    .line 447
    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->set(II)V

    const/16 v1, 0xd

    .line 448
    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->set(II)V

    const/16 v1, 0xe

    .line 449
    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->set(II)V

    .line 451
    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v0, v2

    .line 453
    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v2, v0, v1}, Ljava/util/concurrent/TimeUnit;->toMinutes(J)J

    move-result-wide v0

    return-wide v0
.end method

.method public static getBeforeYesterday()Ljava/lang/String;
    .locals 3

    .line 322
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    const/4 v1, 0x5

    const/4 v2, -0x2

    .line 323
    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->add(II)V

    .line 324
    invoke-virtual {v0}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/DateUtil;->getDateFormat(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getCalcDate(Ljava/util/Date;I)Ljava/util/Date;
    .locals 1

    .line 359
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 360
    invoke-virtual {v0, p0}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    const/4 p0, 0x5

    .line 361
    invoke-virtual {v0, p0, p1}, Ljava/util/Calendar;->add(II)V

    .line 362
    invoke-virtual {v0}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object p0

    return-object p0
.end method

.method public static getCalcDateFormat(Ljava/lang/String;I)Ljava/lang/String;
    .locals 0

    .line 347
    invoke-static {p0}, Lcom/igrs/common/DateUtil;->getDateByDateFormat(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/igrs/common/DateUtil;->getCalcDate(Ljava/util/Date;I)Ljava/util/Date;

    move-result-object p0

    .line 348
    invoke-static {p0}, Lcom/igrs/common/DateUtil;->getDateFormat(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getCalcTime(Ljava/util/Date;III)Ljava/util/Date;
    .locals 1

    .line 375
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    if-eqz p0, :cond_0

    .line 377
    invoke-virtual {v0, p0}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    :cond_0
    const/16 p0, 0xb

    .line 378
    invoke-virtual {v0, p0, p1}, Ljava/util/Calendar;->add(II)V

    const/16 p0, 0xc

    .line 379
    invoke-virtual {v0, p0, p2}, Ljava/util/Calendar;->add(II)V

    const/16 p0, 0xd

    .line 380
    invoke-virtual {v0, p0, p3}, Ljava/util/Calendar;->add(II)V

    .line 381
    invoke-virtual {v0}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object p0

    return-object p0
.end method

.method public static getCurrentMonth()I
    .locals 2

    .line 281
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    const/4 v1, 0x2

    .line 282
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public static getCurrentYear()I
    .locals 2

    .line 271
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    const/4 v1, 0x1

    .line 272
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    return v0
.end method

.method public static getDate(III)Ljava/util/Date;
    .locals 1

    .line 247
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    add-int/lit8 p1, p1, -0x1

    .line 248
    invoke-virtual {v0, p0, p1, p2}, Ljava/util/Calendar;->set(III)V

    .line 249
    invoke-virtual {v0}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object p0

    return-object p0
.end method

.method public static getDate(IIIIII)Ljava/util/Date;
    .locals 8

    .line 397
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v7

    move-object v0, v7

    move v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    .line 398
    invoke-virtual/range {v0 .. v6}, Ljava/util/Calendar;->set(IIIIII)V

    .line 399
    invoke-virtual {v7}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object p0

    return-object p0
.end method

.method public static getDateByDateFormat(Ljava/lang/String;)Ljava/util/Date;
    .locals 1

    .line 205
    sget-object v0, Lcom/igrs/common/DateUtil;->defaultDateFormat:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/text/SimpleDateFormat;

    invoke-static {p0, v0}, Lcom/igrs/common/DateUtil;->getDateByFormat(Ljava/lang/String;Ljava/text/SimpleDateFormat;)Ljava/util/Date;

    move-result-object p0

    return-object p0
.end method

.method public static getDateByDateTimeFormat(Ljava/lang/String;)Ljava/util/Date;
    .locals 1

    .line 195
    sget-object v0, Lcom/igrs/common/DateUtil;->defaultDateTimeFormat:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/text/SimpleDateFormat;

    invoke-static {p0, v0}, Lcom/igrs/common/DateUtil;->getDateByFormat(Ljava/lang/String;Ljava/text/SimpleDateFormat;)Ljava/util/Date;

    move-result-object p0

    return-object p0
.end method

.method public static getDateByFormat(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Date;
    .locals 1

    .line 216
    new-instance v0, Ljava/text/SimpleDateFormat;

    invoke-direct {v0, p1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    invoke-static {p0, v0}, Lcom/igrs/common/DateUtil;->getDateByFormat(Ljava/lang/String;Ljava/text/SimpleDateFormat;)Ljava/util/Date;

    move-result-object p0

    return-object p0
.end method

.method private static getDateByFormat(Ljava/lang/String;Ljava/text/SimpleDateFormat;)Ljava/util/Date;
    .locals 0

    if-nez p1, :cond_0

    .line 229
    sget-object p1, Lcom/igrs/common/DateUtil;->defaultDateTimeFormat:Ljava/lang/ThreadLocal;

    invoke-virtual {p1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/text/SimpleDateFormat;

    .line 231
    :cond_0
    :try_start_0
    invoke-virtual {p1, p0}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p0
    :try_end_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 233
    invoke-virtual {p0}, Ljava/text/ParseException;->printStackTrace()V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static getDateFormat(III)Ljava/lang/String;
    .locals 0

    .line 125
    invoke-static {p0, p1, p2}, Lcom/igrs/common/DateUtil;->getDate(III)Ljava/util/Date;

    move-result-object p0

    invoke-static {p0}, Lcom/igrs/common/DateUtil;->getDateFormat(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getDateFormat(Ljava/util/Date;)Ljava/lang/String;
    .locals 1

    .line 135
    sget-object v0, Lcom/igrs/common/DateUtil;->defaultDateFormat:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/text/SimpleDateFormat;

    invoke-static {p0, v0}, Lcom/igrs/common/DateUtil;->dateSimpleFormat(Ljava/util/Date;Ljava/text/SimpleDateFormat;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getDateFromHMS(J)Ljava/lang/String;
    .locals 1

    .line 101
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0, p0, p1}, Ljava/util/Date;-><init>(J)V

    invoke-static {v0}, Lcom/igrs/common/DateUtil;->getTimeFormat(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getDateFromMillis(J)Ljava/lang/String;
    .locals 1

    .line 91
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0, p0, p1}, Ljava/util/Date;-><init>(J)V

    invoke-static {v0}, Lcom/igrs/common/DateUtil;->getDateFormat(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getDateTimeFormat(Ljava/util/Date;)Ljava/lang/String;
    .locals 1

    .line 112
    sget-object v0, Lcom/igrs/common/DateUtil;->defaultDateTimeFormat:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/text/SimpleDateFormat;

    invoke-static {p0, v0}, Lcom/igrs/common/DateUtil;->dateSimpleFormat(Ljava/util/Date;Ljava/text/SimpleDateFormat;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getDateTimeFromMillis(J)Ljava/lang/String;
    .locals 1

    .line 81
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0, p0, p1}, Ljava/util/Date;-><init>(J)V

    invoke-static {v0}, Lcom/igrs/common/DateUtil;->getDateTimeFormat(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getDayOfMonth()I
    .locals 2

    .line 291
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    const/4 v1, 0x5

    .line 292
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    return v0
.end method

.method public static getDifferenceMillis(JJ)J
    .locals 0

    sub-long/2addr p0, p2

    .line 464
    invoke-static {p0, p1}, Ljava/lang/Math;->abs(J)J

    move-result-wide p0

    return-wide p0
.end method

.method public static getDifferenceMinutes(JJ)J
    .locals 0

    sub-long/2addr p0, p2

    .line 476
    sget-object p2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p2, p0, p1}, Ljava/util/concurrent/TimeUnit;->toMinutes(J)J

    move-result-wide p0

    return-wide p0
.end method

.method public static getIntervalDays(Ljava/lang/String;Ljava/lang/String;)J
    .locals 2

    .line 260
    invoke-static {p1}, Ljava/sql/Date;->valueOf(Ljava/lang/String;)Ljava/sql/Date;

    move-result-object p1

    invoke-virtual {p1}, Ljava/sql/Date;->getTime()J

    move-result-wide v0

    .line 261
    invoke-static {p0}, Ljava/sql/Date;->valueOf(Ljava/lang/String;)Ljava/sql/Date;

    move-result-object p0

    invoke-virtual {p0}, Ljava/sql/Date;->getTime()J

    move-result-wide p0

    sub-long/2addr v0, p0

    const-wide/32 p0, 0x5265c00

    div-long/2addr v0, p0

    return-wide v0
.end method

.method public static getOtherDay(I)Ljava/lang/String;
    .locals 2

    .line 334
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    const/4 v1, 0x5

    .line 335
    invoke-virtual {v0, v1, p0}, Ljava/util/Calendar;->add(II)V

    .line 336
    invoke-virtual {v0}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object p0

    invoke-static {p0}, Lcom/igrs/common/DateUtil;->getDateFormat(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getTimeFormat(Ljava/util/Date;)Ljava/lang/String;
    .locals 1

    .line 145
    sget-object v0, Lcom/igrs/common/DateUtil;->defaultTimeFormat:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/text/SimpleDateFormat;

    invoke-static {p0, v0}, Lcom/igrs/common/DateUtil;->dateSimpleFormat(Ljava/util/Date;Ljava/text/SimpleDateFormat;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getToday()Ljava/lang/String;
    .locals 1

    .line 301
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 302
    invoke-virtual {v0}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/DateUtil;->getDateFormat(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getYearMonthAndDayFrom(Ljava/lang/String;)[I
    .locals 0

    .line 409
    invoke-static {p0}, Lcom/igrs/common/DateUtil;->getDateByDateFormat(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p0

    invoke-static {p0}, Lcom/igrs/common/DateUtil;->getYearMonthAndDayFromDate(Ljava/util/Date;)[I

    move-result-object p0

    return-object p0
.end method

.method public static getYearMonthAndDayFromDate(Ljava/util/Date;)[I
    .locals 4

    .line 418
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 419
    invoke-virtual {v0, p0}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    const/4 p0, 0x3

    new-array p0, p0, [I

    const/4 v1, 0x1

    .line 421
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v2

    const/4 v3, 0x0

    aput v2, p0, v3

    const/4 v2, 0x2

    .line 422
    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v3

    aput v3, p0, v1

    const/4 v1, 0x5

    .line 423
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    aput v0, p0, v2

    return-object p0
.end method

.method public static getYesterday()Ljava/lang/String;
    .locals 3

    .line 311
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    const/4 v1, 0x5

    const/4 v2, -0x1

    .line 312
    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->add(II)V

    .line 313
    invoke-virtual {v0}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/DateUtil;->getDateFormat(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
