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

    .line 42
    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 43
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 44
    array-length v1, p0

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 45
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    .line 46
    if-lez v2, :cond_1

    const/16 v3, 0x20

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 47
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

    .line 45
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 49
    :cond_2
    array-length p0, p0

    if-le p0, p1, :cond_3

    const-string p0, " \u2026"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 50
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static onPacket(B[B)V
    .locals 6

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
    invoke-static {}, Lcom/igrs/fix/DebugLog;->isEnabled()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v0, " "

    const/4 v1, -0x1

    const-string v2, " len="

    const-string v3, "TYPY_TOUCH #"

    if-eqz p0, :cond_2

    .line 22
    :try_start_1
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-wide v3, Lcom/igrs/fix/TouchProbe;->total:J

    invoke-virtual {p0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    array-length v1, p1

    :goto_0
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 v0, 0x40

    invoke-static {p1, v0}, Lcom/igrs/fix/TouchProbe;->hex([BI)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/igrs/fix/DebugLog;->event(Ljava/lang/String;)V

    .line 23
    return-void

    .line 25
    :cond_2
    sget p0, Lcom/igrs/fix/TouchProbe;->logged:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/16 v4, 0x1e

    const-string v5, "hmod_touch"

    if-lt p0, v4, :cond_4

    .line 26
    :try_start_2
    sget-wide p0, Lcom/igrs/fix/TouchProbe;->total:J

    const-wide/16 v0, 0x1f4

    rem-long/2addr p0, v0

    const-wide/16 v0, 0x0

    cmp-long p0, p0, v0

    if-nez p0, :cond_3

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "TYPY_TOUCH \u0432\u0441\u0435\u0433\u043e \u043f\u0430\u043a\u0435\u0442\u043e\u0432: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-wide v0, Lcom/igrs/fix/TouchProbe;->total:J

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v5, p0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 27
    :cond_3
    return-void

    .line 29
    :cond_4
    sget p0, Lcom/igrs/fix/TouchProbe;->logged:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Lcom/igrs/fix/TouchProbe;->logged:I

    .line 30
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-wide v3, Lcom/igrs/fix/TouchProbe;->total:J

    invoke-virtual {p0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    if-nez p1, :cond_5

    goto :goto_1

    :cond_5
    array-length v1, p1

    :goto_1
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 v0, 0x30

    invoke-static {p1, v0}, Lcom/igrs/fix/TouchProbe;->hex([BI)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v5, p0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 32
    goto :goto_2

    .line 31
    :catchall_0
    move-exception p0

    .line 33
    :goto_2
    return-void
.end method

.method public static reset()V
    .locals 2

    .line 37
    const/4 v0, 0x0

    sput v0, Lcom/igrs/fix/TouchProbe;->logged:I

    .line 38
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/igrs/fix/TouchProbe;->total:J

    .line 39
    return-void
.end method
