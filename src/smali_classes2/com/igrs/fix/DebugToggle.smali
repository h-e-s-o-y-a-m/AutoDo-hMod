.class public final Lcom/igrs/fix/DebugToggle;
.super Ljava/lang/Object;
.source "DebugToggle.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/igrs/fix/DebugToggle$Toggle;,
        Lcom/igrs/fix/DebugToggle$Share;,
        Lcom/igrs/fix/DebugToggle$Enable;,
        Lcom/igrs/fix/DebugToggle$Done;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static attach(Landroid/app/Activity;)V
    .locals 7

    .line 32
    const-string v0, "layout"

    :try_start_0
    const-string v1, "rlControlType"

    const-string v2, "id"

    invoke-static {p0, v1, v2}, Lcom/igrs/fix/DebugToggle;->id(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 33
    const-string v2, "hmod_debug_row"

    invoke-static {p0, v2, v0}, Lcom/igrs/fix/DebugToggle;->id(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 34
    const-string v3, "hmod_debug_share_row"

    invoke-static {p0, v3, v0}, Lcom/igrs/fix/DebugToggle;->id(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 35
    if-nez v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 36
    :goto_0
    if-eqz v1, :cond_2

    if-eqz v2, :cond_2

    if-nez v0, :cond_1

    goto :goto_1

    .line 37
    :cond_1
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup;

    .line 38
    invoke-virtual {v3, v1}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    .line 40
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v4, v2, v3, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v2

    .line 41
    invoke-virtual {v3, v2, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    .line 42
    const-string v4, "switch"

    invoke-virtual {v2, v4}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v4

    .line 43
    invoke-static {}, Lcom/igrs/fix/DebugLog;->isEnabled()Z

    move-result v6

    invoke-virtual {v4, v6}, Landroid/view/View;->setActivated(Z)V

    .line 44
    new-instance v6, Lcom/igrs/fix/DebugToggle$Toggle;

    invoke-direct {v6, p0, v4}, Lcom/igrs/fix/DebugToggle$Toggle;-><init>(Landroid/app/Activity;Landroid/view/View;)V

    invoke-virtual {v2, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 46
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    invoke-virtual {v2, v0, v3, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 47
    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v3, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    .line 48
    new-instance v1, Lcom/igrs/fix/DebugToggle$Share;

    invoke-direct {v1, p0}, Lcom/igrs/fix/DebugToggle$Share;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 51
    goto :goto_2

    .line 36
    :cond_2
    :goto_1
    return-void

    .line 49
    :catchall_0
    move-exception p0

    .line 50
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

    .line 52
    :goto_2
    return-void
.end method

.method static id(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)I
    .locals 1

    .line 55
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

    .line 59
    const-string v0, "string"

    invoke-static {p0, p1, v0}, Lcom/igrs/fix/DebugToggle;->id(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 60
    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v0, p2}, Landroid/app/Activity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    :goto_0
    return-object p1
.end method
