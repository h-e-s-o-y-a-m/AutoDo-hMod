.class public Lcom/igrs/statusBar/StatusBarCompat;
.super Ljava/lang/Object;
.source "StatusBarCompat.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static calculateStatusBarColor(II)I
    .locals 6

    int-to-float p1, p1

    const/high16 v0, 0x437f0000    # 255.0f

    div-float/2addr p1, v0

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p1

    shr-int/lit8 p1, p0, 0x10

    and-int/lit16 p1, p1, 0xff

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    and-int/lit16 p0, p0, 0xff

    int-to-float p1, p1

    mul-float/2addr p1, v0

    float-to-double v2, p1

    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    add-double/2addr v2, v4

    double-to-int p1, v2

    int-to-float v1, v1

    mul-float/2addr v1, v0

    float-to-double v1, v1

    add-double/2addr v1, v4

    double-to-int v1, v1

    int-to-float p0, p0

    mul-float/2addr p0, v0

    float-to-double v2, p0

    add-double/2addr v2, v4

    double-to-int p0, v2

    const/high16 v0, -0x1000000

    shl-int/lit8 p1, p1, 0x10

    or-int/2addr p1, v0

    shl-int/lit8 v0, v1, 0x8

    or-int/2addr p1, v0

    or-int/2addr p0, p1

    return p0
.end method

.method public static cancelLightStatusBar(Landroidx/appcompat/app/AppCompatActivity;)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    .line 100
    :cond_0
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getWindow()Landroid/view/Window;

    move-result-object p0

    if-nez p0, :cond_1

    return-void

    .line 104
    :cond_1
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    if-nez p0, :cond_2

    return-void

    .line 108
    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v0

    and-int/lit16 v0, v0, -0x2001

    invoke-virtual {p0, v0}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void
.end method

.method public static changeToLightStatusBar(Landroidx/appcompat/app/AppCompatActivity;)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    .line 82
    :cond_0
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getWindow()Landroid/view/Window;

    move-result-object p0

    if-nez p0, :cond_1

    return-void

    .line 86
    :cond_1
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    if-nez p0, :cond_2

    return-void

    .line 90
    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v0

    or-int/lit16 v0, v0, 0x2000

    invoke-virtual {p0, v0}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void
.end method

.method public static setStatusBarColor(Landroidx/appcompat/app/AppCompatActivity;I)V
    .locals 0

    .line 44
    invoke-static {p0, p1}, Lcom/igrs/statusBar/StatusBarCompatLollipop;->setStatusBarColor(Landroidx/appcompat/app/AppCompatActivity;I)V

    return-void
.end method

.method public static setStatusBarColor(Landroidx/appcompat/app/AppCompatActivity;II)V
    .locals 0

    .line 39
    invoke-static {p1, p2}, Lcom/igrs/statusBar/StatusBarCompat;->calculateStatusBarColor(II)I

    move-result p1

    invoke-static {p0, p1}, Lcom/igrs/statusBar/StatusBarCompat;->setStatusBarColor(Landroidx/appcompat/app/AppCompatActivity;I)V

    return-void
.end method

.method public static setStatusBarColorForCollapsingToolbar(Landroidx/appcompat/app/AppCompatActivity;Lcom/google/android/material/appbar/AppBarLayout;Lcom/google/android/material/appbar/CollapsingToolbarLayout;Landroidx/appcompat/widget/Toolbar;I)V
    .locals 0

    .line 69
    invoke-static {p0, p1, p2, p3, p4}, Lcom/igrs/statusBar/StatusBarCompatLollipop;->setStatusBarColorForCollapsingToolbar(Landroidx/appcompat/app/AppCompatActivity;Lcom/google/android/material/appbar/AppBarLayout;Lcom/google/android/material/appbar/CollapsingToolbarLayout;Landroidx/appcompat/widget/Toolbar;I)V

    return-void
.end method

.method public static translucentStatusBar(Landroidx/appcompat/app/AppCompatActivity;)V
    .locals 1

    const/4 v0, 0x0

    .line 51
    invoke-static {p0, v0}, Lcom/igrs/statusBar/StatusBarCompat;->translucentStatusBar(Landroidx/appcompat/app/AppCompatActivity;Z)V

    return-void
.end method

.method public static translucentStatusBar(Landroidx/appcompat/app/AppCompatActivity;Z)V
    .locals 0

    .line 60
    invoke-static {p0, p1}, Lcom/igrs/statusBar/StatusBarCompatLollipop;->translucentStatusBar(Landroidx/appcompat/app/AppCompatActivity;Z)V

    return-void
.end method
