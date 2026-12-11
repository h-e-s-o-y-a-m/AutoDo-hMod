.class public final Lcom/igrs/fix/Ui;
.super Ljava/lang/Object;
.source "Ui.java"


# static fields
.field private static volatile mainNeedsRecreate:Z

.field private static volatile mainNight:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 51
    const/4 v0, -0x1

    sput v0, Lcom/igrs/fix/Ui;->mainNight:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static applyTheme(Landroid/content/Context;)V
    .locals 1

    .line 21
    :try_start_0
    invoke-static {p0}, Lcom/igrs/fix/Ui;->themeMode(Landroid/content/Context;)I

    move-result p0

    .line 23
    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    :goto_0
    goto :goto_1

    :cond_0
    const/4 v0, 0x2

    if-ne p0, v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, -0x1

    :goto_1
    invoke-static {v0}, Landroidx/appcompat/app/AppCompatDelegate;->setDefaultNightMode(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 25
    goto :goto_2

    .line 24
    :catchall_0
    move-exception p0

    .line 26
    :goto_2
    return-void
.end method

.method public static isNight(Landroid/content/Context;)Z
    .locals 1

    .line 54
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p0, p0, 0x30

    const/16 v0, 0x20

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static onMainResume(Landroid/app/Activity;)V
    .locals 3

    .line 41
    invoke-static {p0}, Lcom/igrs/fix/Ui;->isNight(Landroid/content/Context;)Z

    move-result v0

    .line 42
    sget v1, Lcom/igrs/fix/Ui;->mainNight:I

    if-gez v1, :cond_0

    sput v0, Lcom/igrs/fix/Ui;->mainNight:I

    .line 43
    :cond_0
    sget v1, Lcom/igrs/fix/Ui;->mainNight:I

    const/4 v2, 0x0

    if-eq v0, v1, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    move v0, v2

    .line 44
    :goto_0
    sget-boolean v1, Lcom/igrs/fix/Ui;->mainNeedsRecreate:Z

    if-nez v1, :cond_2

    if-eqz v0, :cond_3

    :cond_2
    invoke-static {}, Lcom/igrs/fix/ServiceForeground;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_4

    :cond_3
    return-void

    .line 45
    :cond_4
    sput-boolean v2, Lcom/igrs/fix/Ui;->mainNeedsRecreate:Z

    .line 46
    const/4 v0, -0x1

    sput v0, Lcom/igrs/fix/Ui;->mainNight:I

    .line 47
    invoke-virtual {p0}, Landroid/app/Activity;->recreate()V

    .line 48
    return-void
.end method

.method public static setThemeMode(Landroid/content/Context;I)V
    .locals 2

    .line 31
    const-string v0, "hmod"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "theme"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 32
    invoke-static {p0}, Lcom/igrs/fix/Ui;->applyTheme(Landroid/content/Context;)V

    .line 33
    const/4 p0, 0x1

    sput-boolean p0, Lcom/igrs/fix/Ui;->mainNeedsRecreate:Z

    .line 34
    return-void
.end method

.method public static statusBar(Landroid/app/Activity;)V
    .locals 2

    .line 59
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 60
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 61
    nop

    .line 62
    invoke-static {p0}, Lcom/igrs/fix/Ui;->isNight(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_0

    const/16 p0, 0x2400

    goto :goto_0

    :cond_0
    const/16 p0, 0x400

    .line 63
    :goto_0
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 64
    return-void
.end method

.method public static themeMode(Landroid/content/Context;)I
    .locals 2

    .line 15
    const-string v0, "hmod"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "theme"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method
