.class final Lcom/igrs/fix/DebugToggle$ThemeClick;
.super Ljava/lang/Object;
.source "DebugToggle.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/fix/DebugToggle;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "ThemeClick"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/igrs/fix/DebugToggle$ThemeClick$Row;,
        Lcom/igrs/fix/DebugToggle$ThemeClick$Confirm;
    }
.end annotation


# instance fields
.field final a:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/igrs/fix/DebugToggle$ThemeClick;->a:Landroid/app/Activity;

    return-void
.end method

.method static mark(Landroid/view/View;I)V
    .locals 4

    .line 129
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/4 v2, 0x3

    if-ge v1, v2, :cond_2

    .line 130
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "check"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    .line 131
    if-eqz v2, :cond_1

    if-ne v1, p1, :cond_0

    move v3, v0

    goto :goto_1

    :cond_0
    const/4 v3, 0x4

    :goto_1
    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 129
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 133
    :cond_2
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 7

    .line 92
    iget-object p1, p0, Lcom/igrs/fix/DebugToggle$ThemeClick;->a:Landroid/app/Activity;

    const-string v0, "hmod_theme_dialog"

    const-string v1, "layout"

    invoke-static {p1, v0, v1}, Lcom/igrs/fix/DebugToggle;->id(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 93
    iget-object v0, p0, Lcom/igrs/fix/DebugToggle$ThemeClick;->a:Landroid/app/Activity;

    const-string v1, "dialog"

    const-string v2, "style"

    invoke-static {v0, v1, v2}, Lcom/igrs/fix/DebugToggle;->id(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 94
    if-nez p1, :cond_0

    return-void

    .line 95
    :cond_0
    if-nez v0, :cond_1

    new-instance v0, Landroid/app/Dialog;

    iget-object v1, p0, Lcom/igrs/fix/DebugToggle$ThemeClick;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    goto :goto_0

    :cond_1
    new-instance v1, Landroid/app/Dialog;

    iget-object v2, p0, Lcom/igrs/fix/DebugToggle$ThemeClick;->a:Landroid/app/Activity;

    invoke-direct {v1, v2, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    move-object v0, v1

    .line 96
    :goto_0
    iget-object v1, p0, Lcom/igrs/fix/DebugToggle$ThemeClick;->a:Landroid/app/Activity;

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 97
    invoke-virtual {v0, p1}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 98
    iget-object v1, p0, Lcom/igrs/fix/DebugToggle$ThemeClick;->a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/igrs/fix/Ui;->themeMode(Landroid/content/Context;)I

    move-result v1

    filled-new-array {v1}, [I

    move-result-object v1

    .line 99
    const/4 v3, 0x0

    move v4, v3

    :goto_1
    const/4 v5, 0x3

    if-ge v4, v5, :cond_2

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "row"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v5

    new-instance v6, Lcom/igrs/fix/DebugToggle$ThemeClick$Row;

    invoke-direct {v6, p1, v1, v4}, Lcom/igrs/fix/DebugToggle$ThemeClick$Row;-><init>(Landroid/view/View;[II)V

    invoke-virtual {v5, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 100
    :cond_2
    aget v3, v1, v3

    invoke-static {p1, v3}, Lcom/igrs/fix/DebugToggle$ThemeClick;->mark(Landroid/view/View;I)V

    .line 101
    const-string v3, "cancel"

    invoke-virtual {p1, v3}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v3

    new-instance v4, Lcom/igrs/fix/DebugToggle$ThemeClick$Confirm;

    iget-object v5, p0, Lcom/igrs/fix/DebugToggle$ThemeClick;->a:Landroid/app/Activity;

    invoke-direct {v4, v5, v0, v2}, Lcom/igrs/fix/DebugToggle$ThemeClick$Confirm;-><init>(Landroid/app/Activity;Landroid/app/Dialog;[I)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 102
    const-string v2, "confirm"

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p1

    new-instance v2, Lcom/igrs/fix/DebugToggle$ThemeClick$Confirm;

    iget-object v3, p0, Lcom/igrs/fix/DebugToggle$ThemeClick;->a:Landroid/app/Activity;

    invoke-direct {v2, v3, v0, v1}, Lcom/igrs/fix/DebugToggle$ThemeClick$Confirm;-><init>(Landroid/app/Activity;Landroid/app/Dialog;[I)V

    invoke-virtual {p1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 103
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 104
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 105
    iget-object p1, p0, Lcom/igrs/fix/DebugToggle$ThemeClick;->a:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float p1, p1

    const v1, 0x3f570a3d    # 0.84f

    mul-float/2addr p1, v1

    float-to-int p1, p1

    .line 106
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, -0x2

    invoke-virtual {v0, p1, v1}, Landroid/view/Window;->setLayout(II)V

    .line 108
    :cond_3
    return-void
.end method
