.class public final Lcom/igrs/fix/TouchProbe;
.super Ljava/lang/Object;
.source "TouchProbe.java"


# static fields
.field private static final MAX_LOGGED:I = 0x1e

.field private static volatile logged:I

.field private static volatile total:J


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static hex([BI)Ljava/lang/String;
    .locals 6

    .line 38
    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 39
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 40
    array-length v1, p0

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 41
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    .line 42
    if-lez v2, :cond_1

    const/16 v3, 0x20

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 43
    :cond_1
    aget-byte v3, p0, v2

    shr-int/lit8 v3, v3, 0x4

    and-int/lit8 v3, v3, 0xf

    const/16 v4, 0x10

    invoke-static {v3, v4}, Ljava/lang/Character;->forDigit(II)C

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    aget-byte v5, p0, v2

    and-int/lit8 v5, v5, 0xf

    invoke-static {v5, v4}, Ljava/lang/Character;->forDigit(II)C

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 41
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 45
    :cond_2
    array-length p0, p0

    if-le p0, p1, :cond_3

    const-string p0, " \u2026"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 46
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static onPacket(B[B)V
    .locals 4

    .line 19
    const/16 v0, 0x44

    if-eq p0, v0, :cond_0

    return-void

    .line 20
    :cond_0
    :try_start_0
    sget-wide v0, Lcom/igrs/fix/TouchProbe;->total:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    sput-wide v0, Lcom/igrs/fix/TouchProbe;->total:J

    .line 21
    sget p0, Lcom/igrs/fix/TouchProbe;->logged:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v0, 0x1e

    const-string v1, "hmod_touch"

    if-lt p0, v0, :cond_2

    .line 22
    :try_start_1
    sget-wide p0, Lcom/igrs/fix/TouchProbe;->total:J

    const-wide/16 v2, 0x1f4

    rem-long/2addr p0, v2

    const-wide/16 v2, 0x0

    cmp-long p0, p0, v2

    if-nez p0, :cond_1

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "TYPY_TOUCH \u0432\u0441\u0435\u0433\u043e \u043f\u0430\u043a\u0435\u0442\u043e\u0432: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-wide v2, Lcom/igrs/fix/TouchProbe;->total:J

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 23
    :cond_1
    return-void

    .line 25
    :cond_2
    sget p0, Lcom/igrs/fix/TouchProbe;->logged:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Lcom/igrs/fix/TouchProbe;->logged:I

    .line 26
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "TYPY_TOUCH #"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-wide v2, Lcom/igrs/fix/TouchProbe;->total:J

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " len="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    if-nez p1, :cond_3

    const/4 v0, -0x1

    goto :goto_0

    :cond_3
    array-length v0, p1

    :goto_0
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 v0, 0x30

    invoke-static {p1, v0}, Lcom/igrs/fix/TouchProbe;->hex([BI)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 28
    goto :goto_1

    .line 27
    :catchall_0
    move-exception p0

    .line 29
    :goto_1
    return-void
.end method

.method public static reset()V
    .locals 2

    .line 33
    const/4 v0, 0x0

    sput v0, Lcom/igrs/fix/TouchProbe;->logged:I

    .line 34
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/igrs/fix/TouchProbe;->total:J

    .line 35
    return-void
.end method
