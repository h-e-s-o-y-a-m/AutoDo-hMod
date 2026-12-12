.class public final Lcom/igrs/fix/LogThrottle;
.super Ljava/lang/Object;
.source "LogThrottle.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/igrs/fix/LogThrottle$Seen;
    }
.end annotation


# static fields
.field private static final MAX_KEYS:I = 0xc8

.field private static final NOISY:[Ljava/lang/String;

.field private static final REPEAT_MS:J = 0xea60L

.field private static final SEEN:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/igrs/fix/LogThrottle$Seen;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 10

    .line 17
    const-string v0, "\"cmd\":3857"

    const-string v1, "cmd:3857"

    const-string v2, "gear_show="

    const-string v3, "changeLanguage"

    const-string v4, "ORIENTATION_PORTRAIT"

    const-string v5, "ORIENTATION_LANDSCAPE"

    const-string v6, "SystemEvent code=10005"

    const-string v7, "checkState()"

    const-string v8, "btnState->"

    const-string v9, "event code:10005"

    filled-new-array/range {v0 .. v9}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/igrs/fix/LogThrottle;->NOISY:[Ljava/lang/String;

    .line 29
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/igrs/fix/LogThrottle;->SEEN:Ljava/util/HashMap;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static filter(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 10

    .line 35
    if-eqz p1, :cond_6

    invoke-static {p1}, Lcom/igrs/fix/LogThrottle;->noisy(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 36
    :cond_0
    const/16 v0, 0x7b

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 37
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 v1, 0x7c

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    const/4 v1, 0x0

    if-lez v0, :cond_1

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    move-object v0, p1

    :goto_0
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 38
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 39
    sget-object v0, Lcom/igrs/fix/LogThrottle;->SEEN:Ljava/util/HashMap;

    monitor-enter v0

    .line 40
    :try_start_0
    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/igrs/fix/LogThrottle$Seen;

    .line 41
    const/4 v5, 0x0

    if-nez v4, :cond_3

    .line 42
    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v4

    const/16 v6, 0xc8

    if-lt v4, v6, :cond_2

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 43
    :cond_2
    new-instance v4, Lcom/igrs/fix/LogThrottle$Seen;

    invoke-direct {v4, v5}, Lcom/igrs/fix/LogThrottle$Seen;-><init>(Lcom/igrs/fix/LogThrottle$1;)V

    .line 44
    invoke-virtual {v0, p0, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 45
    :cond_3
    iget-object p0, v4, Lcom/igrs/fix/LogThrottle$Seen;->msg:Ljava/lang/String;

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    iget-wide v6, v4, Lcom/igrs/fix/LogThrottle$Seen;->at:J

    sub-long v6, v2, v6

    const-wide/32 v8, 0xea60

    cmp-long p0, v6, v8

    if-gez p0, :cond_4

    .line 46
    iget p0, v4, Lcom/igrs/fix/LogThrottle$Seen;->skipped:I

    add-int/lit8 p0, p0, 0x1

    iput p0, v4, Lcom/igrs/fix/LogThrottle$Seen;->skipped:I

    .line 47
    monitor-exit v0

    return-object v5

    .line 49
    :cond_4
    :goto_1
    iget p0, v4, Lcom/igrs/fix/LogThrottle$Seen;->skipped:I

    .line 50
    iput-object p1, v4, Lcom/igrs/fix/LogThrottle$Seen;->msg:Ljava/lang/String;

    .line 51
    iput-wide v2, v4, Lcom/igrs/fix/LogThrottle$Seen;->at:J

    .line 52
    iput v1, v4, Lcom/igrs/fix/LogThrottle$Seen;->skipped:I

    .line 53
    if-lez p0, :cond_5

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " [\u0434\u043e \u044d\u0442\u043e\u0433\u043e \u043f\u0440\u043e\u043f\u0443\u0449\u0435\u043d\u043e \u043e\u0434\u0438\u043d\u0430\u043a\u043e\u0432\u044b\u0445 \u0441\u0442\u0440\u043e\u043a: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "]"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_5
    monitor-exit v0

    return-object p1

    .line 54
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 35
    :cond_6
    :goto_2
    return-object p1
.end method

.method private static noisy(Ljava/lang/String;)Z
    .locals 5

    .line 58
    sget-object v0, Lcom/igrs/fix/LogThrottle;->NOISY:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    invoke-virtual {p0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 59
    :cond_1
    return v2
.end method
