.class public final Lcom/igrs/fix/WifiTouch;
.super Ljava/lang/Object;
.source "WifiTouch.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/igrs/fix/WifiTouch$Click;
    }
.end annotation


# static fields
.field private static final KEY:Ljava/lang/String; = "wifi_touch"

.field private static final STEPS:[I

.field private static app:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 20
    const/4 v0, 0x0

    const/4 v1, 0x4

    const/4 v2, -0x1

    const/4 v3, 0x1

    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/igrs/fix/WifiTouch;->STEPS:[I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$002(Landroid/content/Context;)Landroid/content/Context;
    .locals 0

    .line 15
    sput-object p0, Lcom/igrs/fix/WifiTouch;->app:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$100()[I
    .locals 1

    .line 15
    sget-object v0, Lcom/igrs/fix/WifiTouch;->STEPS:[I

    return-object v0
.end method

.method public static controlType(I)I
    .locals 3

    .line 31
    :try_start_0
    sget-object v0, Lcom/igrs/fix/WifiTouch;->app:Landroid/content/Context;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v0

    .line 32
    :goto_0
    if-nez v0, :cond_1

    return p0

    .line 33
    :cond_1
    invoke-static {v0}, Lcom/igrs/fix/WifiTouch;->value(Landroid/content/Context;)I

    move-result v0

    .line 34
    if-gez v0, :cond_2

    return p0

    .line 35
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u041a\u0430\u0441\u0430\u043d\u0438\u044f \u043f\u043e Wi-Fi: controlType "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u2192 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/igrs/fix/DebugLog;->event(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 36
    return v0

    .line 37
    :catchall_0
    move-exception v0

    .line 38
    return p0
.end method

.method static label(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 43
    invoke-static {p0}, Lcom/igrs/fix/WifiTouch;->value(Landroid/content/Context;)I

    move-result p0

    .line 44
    if-gez p0, :cond_0

    const-string p0, "wifi_touch_off"

    invoke-static {p0}, Lcom/igrs/fix/Txt;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "wifi_touch_v"

    invoke-static {v1}, Lcom/igrs/fix/Txt;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method static value(Landroid/content/Context;)I
    .locals 2

    .line 25
    const-string v0, "hmod"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "wifi_touch"

    const/4 v1, -0x1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method
