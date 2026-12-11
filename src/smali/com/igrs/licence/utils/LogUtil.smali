.class public Lcom/igrs/licence/utils/LogUtil;
.super Ljava/lang/Object;
.source "LogUtil.java"


# static fields
.field private static SHOW_LOG:Z = false

.field static TAG:Ljava/lang/String; = "IGRS_LICENCE"


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static d(Ljava/lang/String;)V
    .locals 1

    .line 22
    sget-boolean v0, Lcom/igrs/licence/utils/LogUtil;->SHOW_LOG:Z

    if-eqz v0, :cond_0

    .line 23
    sget-object v0, Lcom/igrs/licence/utils/LogUtil;->TAG:Ljava/lang/String;

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method public static d(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 28
    sget-boolean v0, Lcom/igrs/licence/utils/LogUtil;->SHOW_LOG:Z

    if-eqz v0, :cond_0

    .line 29
    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method public static e(Ljava/lang/String;)V
    .locals 1

    .line 46
    sget-boolean v0, Lcom/igrs/licence/utils/LogUtil;->SHOW_LOG:Z

    if-eqz v0, :cond_0

    .line 47
    sget-object v0, Lcom/igrs/licence/utils/LogUtil;->TAG:Ljava/lang/String;

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method public static e(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 52
    sget-boolean v0, Lcom/igrs/licence/utils/LogUtil;->SHOW_LOG:Z

    if-eqz v0, :cond_0

    .line 53
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method public static i(Ljava/lang/String;)V
    .locals 1

    .line 34
    sget-boolean v0, Lcom/igrs/licence/utils/LogUtil;->SHOW_LOG:Z

    if-eqz v0, :cond_0

    .line 35
    sget-object v0, Lcom/igrs/licence/utils/LogUtil;->TAG:Ljava/lang/String;

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method public static i(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 40
    sget-boolean v0, Lcom/igrs/licence/utils/LogUtil;->SHOW_LOG:Z

    if-eqz v0, :cond_0

    .line 41
    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method public static setShowLog(Z)V
    .locals 0

    .line 18
    sput-boolean p0, Lcom/igrs/licence/utils/LogUtil;->SHOW_LOG:Z

    return-void
.end method

.method public static v(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 58
    sget-boolean v0, Lcom/igrs/licence/utils/LogUtil;->SHOW_LOG:Z

    if-eqz v0, :cond_0

    .line 59
    invoke-static {p0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method public static w(Ljava/lang/String;)V
    .locals 1

    .line 64
    sget-boolean v0, Lcom/igrs/licence/utils/LogUtil;->SHOW_LOG:Z

    if-eqz v0, :cond_0

    .line 65
    sget-object v0, Lcom/igrs/licence/utils/LogUtil;->TAG:Ljava/lang/String;

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method public static w(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 70
    sget-boolean v0, Lcom/igrs/licence/utils/LogUtil;->SHOW_LOG:Z

    if-eqz v0, :cond_0

    .line 71
    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method
