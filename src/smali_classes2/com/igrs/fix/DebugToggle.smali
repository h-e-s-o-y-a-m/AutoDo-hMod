.class public final Lcom/igrs/fix/DebugToggle;
.super Ljava/lang/Object;
.source "DebugToggle.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/igrs/fix/DebugToggle$ThemeClick;,
        Lcom/igrs/fix/DebugToggle$Toggle;,
        Lcom/igrs/fix/DebugToggle$Share;,
        Lcom/igrs/fix/DebugToggle$Enable;,
        Lcom/igrs/fix/DebugToggle$Done;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static attach(Landroid/app/Activity;)V
    .locals 10

    .line 33
    const-string v0, "layout"

    :try_start_0
    const-string v1, "rlControlType"

    const-string v2, "id"

    invoke-static {p0, v1, v2}, Lcom/igrs/fix/DebugToggle;->id(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 34
    const-string v2, "hmod_debug_row"

    invoke-static {p0, v2, v0}, Lcom/igrs/fix/DebugToggle;->id(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 35
    const-string v3, "hmod_debug_share_row"

    invoke-static {p0, v3, v0}, Lcom/igrs/fix/DebugToggle;->id(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    .line 36
    if-nez v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 37
    :goto_0
    if-eqz v1, :cond_4

    if-eqz v2, :cond_4

    if-nez v3, :cond_1

    goto/16 :goto_1

    .line 38
    :cond_1
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    check-cast v4, Landroid/view/ViewGroup;

    .line 39
    invoke-virtual {v4, v1}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    .line 41
    const-string v5, "hmod_theme_row"

    invoke-static {p0, v5, v0}, Lcom/igrs/fix/DebugToggle;->id(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 42
    const-string v5, "value"

    const/4 v6, 0x0

    if-eqz v0, :cond_2

    .line 43
    :try_start_1
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v7

    invoke-virtual {v7, v0, v4, v6}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v7

    .line 44
    add-int/lit8 v8, v1, 0x1

    invoke-virtual {v4, v7, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    .line 45
    invoke-virtual {v7, v5}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 46
    invoke-static {p0}, Lcom/igrs/fix/Ui;->themeMode(Landroid/content/Context;)I

    move-result v9

    invoke-static {p0, v9}, Lcom/igrs/fix/DebugToggle;->themeName(Landroid/app/Activity;I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v1, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 47
    new-instance v1, Lcom/igrs/fix/DebugToggle$ThemeClick;

    invoke-direct {v1, p0}, Lcom/igrs/fix/DebugToggle$ThemeClick;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v7, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    move v1, v8

    .line 50
    :cond_2
    if-eqz v0, :cond_3

    .line 51
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v7

    invoke-virtual {v7, v0, v4, v6}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 52
    add-int/lit8 v7, v1, 0x1

    invoke-virtual {v4, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    .line 53
    const-string v1, "title"

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    const-string v8, "wifi_touch"

    invoke-static {v8}, Lcom/igrs/fix/Txt;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 54
    invoke-virtual {v0, v5}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 55
    invoke-static {p0}, Lcom/igrs/fix/WifiTouch;->label(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 56
    new-instance v5, Lcom/igrs/fix/WifiTouch$Click;

    invoke-direct {v5, p0, v1}, Lcom/igrs/fix/WifiTouch$Click;-><init>(Landroid/content/Context;Landroid/widget/TextView;)V

    invoke-virtual {v0, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    move v1, v7

    .line 59
    :cond_3
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    invoke-virtual {v0, v2, v4, v6}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 60
    invoke-virtual {v4, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    .line 61
    const-string v2, "switch"

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    .line 62
    invoke-static {}, Lcom/igrs/fix/DebugLog;->isEnabled()Z

    move-result v5

    invoke-virtual {v2, v5}, Landroid/view/View;->setActivated(Z)V

    .line 63
    new-instance v5, Lcom/igrs/fix/DebugToggle$Toggle;

    invoke-direct {v5, p0, v2}, Lcom/igrs/fix/DebugToggle$Toggle;-><init>(Landroid/app/Activity;Landroid/view/View;)V

    invoke-virtual {v0, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 65
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    invoke-virtual {v0, v3, v4, v6}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 66
    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v4, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    .line 67
    new-instance v1, Lcom/igrs/fix/DebugToggle$Share;

    invoke-direct {v1, p0}, Lcom/igrs/fix/DebugToggle$Share;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 70
    goto :goto_2

    .line 37
    :cond_4
    :goto_1
    return-void

    .line 68
    :catchall_0
    move-exception p0

    .line 69
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DebugToggle: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/igrs/fix/DebugLog;->event(Ljava/lang/String;)V

    .line 71
    :goto_2
    return-void
.end method

.method static id(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)I
    .locals 1

    .line 74
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p1, p2, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static varargs str(Landroid/app/Activity;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .locals 1

    .line 78
    const-string v0, "string"

    invoke-static {p0, p1, v0}, Lcom/igrs/fix/DebugToggle;->id(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 79
    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v0, p2}, Landroid/app/Activity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method static themeName(Landroid/app/Activity;I)Ljava/lang/String;
    .locals 1

    .line 83
    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    const-string p1, "hmod_theme_light"

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    const-string p1, "hmod_theme_dark"

    goto :goto_0

    :cond_1
    const-string p1, "hmod_theme_system"

    :goto_0
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p0, p1, v0}, Lcom/igrs/fix/DebugToggle;->str(Landroid/app/Activity;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
