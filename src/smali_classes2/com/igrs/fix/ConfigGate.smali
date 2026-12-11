.class public final Lcom/igrs/fix/ConfigGate;
.super Ljava/lang/Object;
.source "ConfigGate.java"


# static fields
.field private static final SCREEN_MASK:I = 0x1d80

.field private static last:Landroid/content/res/Configuration;

.field private static lastRotation:I

.field private static owner:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 23
    const/4 v0, -0x1

    sput v0, Lcom/igrs/fix/ConfigGate;->lastRotation:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized needRestart(Landroid/app/Service;Landroid/content/res/Configuration;)Z
    .locals 6

    const-class v0, Lcom/igrs/fix/ConfigGate;

    monitor-enter v0

    .line 28
    const/4 v1, 0x1

    :try_start_0
    invoke-static {p0}, Lcom/igrs/fix/ConfigGate;->rotation(Landroid/app/Service;)I

    move-result v2

    .line 29
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p0

    .line 30
    sget-object v3, Lcom/igrs/fix/ConfigGate;->last:Landroid/content/res/Configuration;

    if-eqz v3, :cond_4

    sget v4, Lcom/igrs/fix/ConfigGate;->owner:I

    if-eq v4, p0, :cond_0

    goto/16 :goto_3

    .line 38
    :cond_0
    invoke-virtual {v3, p1}, Landroid/content/res/Configuration;->diff(Landroid/content/res/Configuration;)I

    move-result p0

    .line 39
    and-int/lit16 v3, p0, 0x1d80

    if-nez v3, :cond_2

    sget v3, Lcom/igrs/fix/ConfigGate;->lastRotation:I

    if-eq v2, v3, :cond_1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    move v3, v1

    .line 40
    :goto_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "config: diff=0x"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v4, " rotation "

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget v4, Lcom/igrs/fix/ConfigGate;->lastRotation:I

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v4, "\u2192"

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v4, " keyboard="

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget v4, p1, Landroid/content/res/Configuration;->keyboard:I

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v4, " hardKeyboardHidden="

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget v4, p1, Landroid/content/res/Configuration;->hardKeyboardHidden:I

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v4, " navigation="

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget v4, p1, Landroid/content/res/Configuration;->navigation:I

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 42
    if-eqz v3, :cond_3

    const-string v4, " \u2192 \u043f\u0435\u0440\u0435\u0437\u0430\u043f\u0443\u0441\u043a \u043a\u043e\u0434\u0438\u0440\u043e\u0432\u0449\u0438\u043a\u0430"

    goto :goto_2

    :cond_3
    const-string v4, " \u2192 \u0431\u0435\u0437 \u043f\u0435\u0440\u0435\u0437\u0430\u043f\u0443\u0441\u043a\u0430"

    :goto_2
    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 40
    invoke-static {p0}, Lcom/igrs/fix/DebugLog;->event(Ljava/lang/String;)V

    .line 43
    new-instance p0, Landroid/content/res/Configuration;

    invoke-direct {p0, p1}, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V

    sput-object p0, Lcom/igrs/fix/ConfigGate;->last:Landroid/content/res/Configuration;

    .line 44
    sput v2, Lcom/igrs/fix/ConfigGate;->lastRotation:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 45
    monitor-exit v0

    return v3

    .line 32
    :cond_4
    :goto_3
    :try_start_1
    sput p0, Lcom/igrs/fix/ConfigGate;->owner:I

    .line 33
    new-instance p0, Landroid/content/res/Configuration;

    invoke-direct {p0, p1}, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V

    sput-object p0, Lcom/igrs/fix/ConfigGate;->last:Landroid/content/res/Configuration;

    .line 34
    sput v2, Lcom/igrs/fix/ConfigGate;->lastRotation:I

    .line 35
    const-string p0, "config: \u043f\u0435\u0440\u0432\u044b\u0439 \u0432\u044b\u0437\u043e\u0432, \u043f\u0435\u0440\u0435\u0437\u0430\u043f\u0443\u0441\u043a \u043a\u0430\u043a \u0432 \u043e\u0440\u0438\u0433\u0438\u043d\u0430\u043b\u0435"

    invoke-static {p0}, Lcom/igrs/fix/DebugLog;->event(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 36
    monitor-exit v0

    return v1

    .line 46
    :catchall_0
    move-exception p0

    .line 47
    monitor-exit v0

    return v1
.end method

.method private static rotation(Landroid/app/Service;)I
    .locals 1

    .line 53
    :try_start_0
    const-string v0, "window"

    invoke-virtual {p0, v0}, Landroid/app/Service;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/WindowManager;

    .line 54
    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Display;->getRotation()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 55
    :catchall_0
    move-exception p0

    .line 56
    const/4 p0, -0x1

    return p0
.end method
