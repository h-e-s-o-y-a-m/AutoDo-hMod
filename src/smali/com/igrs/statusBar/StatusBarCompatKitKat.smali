.class Lcom/igrs/statusBar/StatusBarCompatKitKat;
.super Ljava/lang/Object;
.source "StatusBarCompatKitKat.java"


# static fields
.field private static final TAG_FAKE_STATUS_BAR_VIEW:Ljava/lang/String; = "statusBarView"

.field private static final TAG_MARGIN_ADDED:Ljava/lang/String; = "marginAdded"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addFakeStatusBarView(Landroidx/appcompat/app/AppCompatActivity;II)Landroid/view/View;
    .locals 3

    .line 48
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 49
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 51
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 52
    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {p0, v2, p2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 p2, 0x30

    .line 53
    iput p2, p0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 54
    invoke-virtual {v1, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 55
    invoke-virtual {v1, p1}, Landroid/view/View;->setBackgroundColor(I)V

    const-string p0, "statusBarView"

    .line 56
    invoke-virtual {v1, p0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 58
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-object v1
.end method

.method private static addMarginTopToContentChild(Landroid/view/View;I)V
    .locals 3

    if-nez p0, :cond_0

    return-void

    .line 82
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "marginAdded"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 83
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 84
    iget v2, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    add-int/2addr v2, p1

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 85
    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 86
    invoke-virtual {p0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    :cond_1
    return-void
.end method

.method private static getStatusBarHeight(Landroid/content/Context;)I
    .locals 4

    .line 36
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "dimen"

    const-string v2, "android"

    const-string v3, "status_bar_height"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_0

    .line 38
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static removeFakeStatusBarViewIfExist(Landroidx/appcompat/app/AppCompatActivity;)V
    .locals 1

    .line 66
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getWindow()Landroid/view/Window;

    move-result-object p0

    .line 67
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/view/ViewGroup;

    const-string v0, "statusBarView"

    .line 69
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 71
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method private static removeMarginTopOfContentChild(Landroid/view/View;I)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    const-string v0, "marginAdded"

    .line 97
    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 98
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 99
    iget v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    sub-int/2addr v1, p1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 100
    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p1, 0x0

    .line 101
    invoke-virtual {p0, p1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    :cond_1
    return-void
.end method

.method static setStatusBarColor(Landroidx/appcompat/app/AppCompatActivity;I)V
    .locals 3

    .line 115
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/high16 v1, 0x4000000

    .line 116
    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    const v1, 0x1020002

    .line 118
    invoke-virtual {v0, v1}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    .line 119
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 120
    invoke-static {p0}, Lcom/igrs/statusBar/StatusBarCompatKitKat;->getStatusBarHeight(Landroid/content/Context;)I

    move-result v2

    .line 122
    invoke-static {p0}, Lcom/igrs/statusBar/StatusBarCompatKitKat;->removeFakeStatusBarViewIfExist(Landroidx/appcompat/app/AppCompatActivity;)V

    .line 123
    invoke-static {p0, p1, v2}, Lcom/igrs/statusBar/StatusBarCompatKitKat;->addFakeStatusBarView(Landroidx/appcompat/app/AppCompatActivity;II)Landroid/view/View;

    .line 124
    invoke-static {v0, v2}, Lcom/igrs/statusBar/StatusBarCompatKitKat;->addMarginTopToContentChild(Landroid/view/View;I)V

    if-eqz v0, :cond_0

    .line 127
    invoke-static {v0, v1}, Landroidx/core/view/ViewCompat;->setFitsSystemWindows(Landroid/view/View;Z)V

    :cond_0
    return-void
.end method

.method static setStatusBarColorForCollapsingToolbar(Landroidx/appcompat/app/AppCompatActivity;Lcom/google/android/material/appbar/AppBarLayout;Lcom/google/android/material/appbar/CollapsingToolbarLayout;Landroidx/appcompat/widget/Toolbar;I)V
    .locals 5

    .line 167
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/high16 v1, 0x4000000

    .line 168
    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    const v1, 0x1020002

    .line 169
    invoke-virtual {v0, v1}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    .line 171
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 172
    invoke-virtual {v0, v1}, Landroid/view/View;->setFitsSystemWindows(Z)V

    .line 173
    invoke-virtual {p1}, Lcom/google/android/material/appbar/AppBarLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    invoke-virtual {v2, v1}, Landroid/view/View;->setFitsSystemWindows(Z)V

    .line 174
    invoke-virtual {p1, v1}, Lcom/google/android/material/appbar/AppBarLayout;->setFitsSystemWindows(Z)V

    .line 175
    invoke-virtual {p2, v1}, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->setFitsSystemWindows(Z)V

    .line 176
    invoke-virtual {p2, v1}, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/View;->setFitsSystemWindows(Z)V

    .line 178
    invoke-virtual {p3, v1}, Landroidx/appcompat/widget/Toolbar;->setFitsSystemWindows(Z)V

    .line 179
    invoke-virtual {p3}, Landroidx/appcompat/widget/Toolbar;->getTag()Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_0

    .line 180
    invoke-virtual {p3}, Landroidx/appcompat/widget/Toolbar;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Lcom/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams;

    .line 181
    invoke-static {p0}, Lcom/igrs/statusBar/StatusBarCompatKitKat;->getStatusBarHeight(Landroid/content/Context;)I

    move-result v2

    .line 182
    iget v3, v1, Lcom/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams;->height:I

    add-int/2addr v3, v2

    iput v3, v1, Lcom/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams;->height:I

    .line 183
    invoke-virtual {p3, v1}, Landroidx/appcompat/widget/Toolbar;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 184
    invoke-virtual {p3}, Landroidx/appcompat/widget/Toolbar;->getPaddingLeft()I

    move-result v1

    invoke-virtual {p3}, Landroidx/appcompat/widget/Toolbar;->getPaddingTop()I

    move-result v3

    add-int/2addr v3, v2

    invoke-virtual {p3}, Landroidx/appcompat/widget/Toolbar;->getPaddingRight()I

    move-result v2

    invoke-virtual {p3}, Landroidx/appcompat/widget/Toolbar;->getPaddingBottom()I

    move-result v4

    invoke-virtual {p3, v1, v3, v2, v4}, Landroidx/appcompat/widget/Toolbar;->setPadding(IIII)V

    const/4 v1, 0x1

    .line 185
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroidx/appcompat/widget/Toolbar;->setTag(Ljava/lang/Object;)V

    .line 188
    :cond_0
    invoke-static {p0}, Lcom/igrs/statusBar/StatusBarCompatKitKat;->getStatusBarHeight(Landroid/content/Context;)I

    move-result p3

    .line 189
    invoke-static {p0}, Lcom/igrs/statusBar/StatusBarCompatKitKat;->removeFakeStatusBarViewIfExist(Landroidx/appcompat/app/AppCompatActivity;)V

    .line 190
    invoke-static {v0, p3}, Lcom/igrs/statusBar/StatusBarCompatKitKat;->removeMarginTopOfContentChild(Landroid/view/View;I)V

    .line 191
    invoke-static {p0, p4, p3}, Lcom/igrs/statusBar/StatusBarCompatKitKat;->addFakeStatusBarView(Landroidx/appcompat/app/AppCompatActivity;II)Landroid/view/View;

    move-result-object p0

    .line 193
    invoke-virtual {p1}, Lcom/google/android/material/appbar/AppBarLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p3

    check-cast p3, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;

    invoke-virtual {p3}, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;->getBehavior()Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior;

    move-result-object p3

    const/4 p4, 0x0

    if-eqz p3, :cond_2

    .line 194
    instance-of v0, p3, Lcom/google/android/material/appbar/AppBarLayout$Behavior;

    if-eqz v0, :cond_2

    .line 195
    check-cast p3, Lcom/google/android/material/appbar/AppBarLayout$Behavior;

    invoke-virtual {p3}, Lcom/google/android/material/appbar/AppBarLayout$Behavior;->getTopAndBottomOffset()I

    move-result p3

    .line 196
    invoke-static {p3}, Ljava/lang/Math;->abs(I)I

    move-result p3

    invoke-virtual {p1}, Lcom/google/android/material/appbar/AppBarLayout;->getHeight()I

    move-result v0

    invoke-virtual {p2}, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getScrimVisibleHeightTrigger()I

    move-result v1

    sub-int/2addr v0, v1

    if-le p3, v0, :cond_1

    const/high16 p3, 0x3f800000    # 1.0f

    .line 197
    invoke-virtual {p0, p3}, Landroid/view/View;->setAlpha(F)V

    goto :goto_0

    .line 199
    :cond_1
    invoke-virtual {p0, p4}, Landroid/view/View;->setAlpha(F)V

    goto :goto_0

    .line 202
    :cond_2
    invoke-virtual {p0, p4}, Landroid/view/View;->setAlpha(F)V

    .line 205
    :goto_0
    new-instance p3, Lcom/igrs/statusBar/StatusBarCompatKitKat$1;

    invoke-direct {p3, p2, p0}, Lcom/igrs/statusBar/StatusBarCompatKitKat$1;-><init>(Lcom/google/android/material/appbar/CollapsingToolbarLayout;Landroid/view/View;)V

    invoke-virtual {p1, p3}, Lcom/google/android/material/appbar/AppBarLayout;->addOnOffsetChangedListener(Lcom/google/android/material/appbar/AppBarLayout$OnOffsetChangedListener;)V

    return-void
.end method

.method static translucentStatusBar(Landroidx/appcompat/app/AppCompatActivity;)V
    .locals 2

    .line 140
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/high16 v1, 0x4000000

    .line 141
    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    const v0, 0x1020002

    .line 143
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    .line 144
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 146
    invoke-static {p0}, Lcom/igrs/statusBar/StatusBarCompatKitKat;->removeFakeStatusBarViewIfExist(Landroidx/appcompat/app/AppCompatActivity;)V

    .line 147
    invoke-static {p0}, Lcom/igrs/statusBar/StatusBarCompatKitKat;->getStatusBarHeight(Landroid/content/Context;)I

    move-result p0

    invoke-static {v0, p0}, Lcom/igrs/statusBar/StatusBarCompatKitKat;->removeMarginTopOfContentChild(Landroid/view/View;I)V

    if-eqz v0, :cond_0

    .line 149
    invoke-static {v0, v1}, Landroidx/core/view/ViewCompat;->setFitsSystemWindows(Landroid/view/View;Z)V

    :cond_0
    return-void
.end method
