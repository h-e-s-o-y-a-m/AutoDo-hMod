.class public Lcom/igrs/statusBar/StatusBarUtils;
.super Ljava/lang/Object;
.source "StatusBarUtils.java"


# instance fields
.field private final mActivity:Landroid/app/Activity;

.field private mColor:I

.field private mContentResourseIdInDrawer:I

.field private mDrawable:Landroid/graphics/drawable/Drawable;

.field private mIsActionBar:Z

.field private mIsDrawerLayout:Z


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 1

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 24
    iput v0, p0, Lcom/igrs/statusBar/StatusBarUtils;->mColor:I

    .line 35
    iput-object p1, p0, Lcom/igrs/statusBar/StatusBarUtils;->mActivity:Landroid/app/Activity;

    return-void
.end method

.method private addStatusViewWithColor(Landroid/app/Activity;I)V
    .locals 7

    .line 180
    invoke-virtual {p0}, Lcom/igrs/statusBar/StatusBarUtils;->isDrawerLayout()Z

    move-result v0

    const v1, 0x1020002

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 182
    invoke-virtual {p1, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 184
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 185
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .line 186
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 187
    new-instance v3, Landroid/view/View;

    invoke-direct {v3, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 188
    new-instance v4, Landroid/view/ViewGroup$LayoutParams;

    const/4 v5, -0x1

    .line 189
    invoke-static {p1}, Lcom/igrs/statusBar/StatusBarUtils;->getStatusBarHeight(Landroid/app/Activity;)I

    move-result v6

    invoke-direct {v4, v5, v6}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 190
    invoke-virtual {v3, p2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 192
    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 194
    check-cast v0, Landroidx/drawerlayout/widget/DrawerLayout;

    .line 196
    iget p2, p0, Lcom/igrs/statusBar/StatusBarUtils;->mContentResourseIdInDrawer:I

    invoke-virtual {p1, p2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 198
    invoke-virtual {v0, p1}, Landroidx/drawerlayout/widget/DrawerLayout;->removeView(Landroid/view/View;)V

    .line 200
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    invoke-virtual {v1, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 202
    invoke-virtual {v0, v1, v2}, Landroidx/drawerlayout/widget/DrawerLayout;->addView(Landroid/view/View;I)V

    goto :goto_0

    .line 205
    :cond_0
    iget-object v0, p0, Lcom/igrs/statusBar/StatusBarUtils;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 206
    iget-object v1, p0, Lcom/igrs/statusBar/StatusBarUtils;->mActivity:Landroid/app/Activity;

    invoke-static {v1}, Lcom/igrs/statusBar/StatusBarUtils;->getStatusBarHeight(Landroid/app/Activity;)I

    move-result v1

    invoke-virtual {v0, v2, v1, v2, v2}, Landroid/view/ViewGroup;->setPadding(IIII)V

    .line 209
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/view/Window;->setStatusBarColor(I)V

    :goto_0
    return-void
.end method

.method private addStatusViewWithDrawble(Landroid/app/Activity;Landroid/graphics/drawable/Drawable;)V
    .locals 5

    .line 231
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 232
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x1

    .line 233
    invoke-static {p1}, Lcom/igrs/statusBar/StatusBarUtils;->getStatusBarHeight(Landroid/app/Activity;)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 235
    invoke-virtual {v0, p2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 239
    invoke-virtual {p0}, Lcom/igrs/statusBar/StatusBarUtils;->isDrawerLayout()Z

    move-result p2

    const v2, 0x1020002

    const/4 v3, 0x0

    if-eqz p2, :cond_0

    .line 241
    invoke-virtual {p1, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/view/ViewGroup;

    .line 243
    invoke-virtual {p2, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p2

    .line 244
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    .line 245
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 247
    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 249
    check-cast p2, Landroidx/drawerlayout/widget/DrawerLayout;

    .line 251
    iget v0, p0, Lcom/igrs/statusBar/StatusBarUtils;->mContentResourseIdInDrawer:I

    invoke-virtual {p1, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 253
    invoke-virtual {p2, p1}, Landroidx/drawerlayout/widget/DrawerLayout;->removeView(Landroid/view/View;)V

    .line 255
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-virtual {v2, p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 257
    invoke-virtual {p2, v2, v3}, Landroidx/drawerlayout/widget/DrawerLayout;->addView(Landroid/view/View;I)V

    goto :goto_0

    .line 260
    :cond_0
    iget-object p1, p0, Lcom/igrs/statusBar/StatusBarUtils;->mActivity:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    .line 261
    invoke-virtual {p1, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 263
    iget-object p1, p0, Lcom/igrs/statusBar/StatusBarUtils;->mActivity:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    .line 264
    iget-object p2, p0, Lcom/igrs/statusBar/StatusBarUtils;->mActivity:Landroid/app/Activity;

    invoke-static {p2}, Lcom/igrs/statusBar/StatusBarUtils;->getStatusBarHeight(Landroid/app/Activity;)I

    move-result p2

    invoke-virtual {p1, v3, p2, v3, v3}, Landroid/view/ViewGroup;->setPadding(IIII)V

    :goto_0
    return-void
.end method

.method public static fitsSystemWindows(Landroid/app/Activity;)V
    .locals 2

    const v0, 0x1020002

    .line 128
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    .line 129
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 v1, 0x1

    .line 131
    invoke-virtual {p0, v1}, Landroid/view/View;->setFitsSystemWindows(Z)V

    .line 133
    instance-of v1, p0, Landroidx/drawerlayout/widget/DrawerLayout;

    if-eqz v1, :cond_0

    .line 134
    check-cast p0, Landroidx/drawerlayout/widget/DrawerLayout;

    .line 136
    invoke-virtual {p0, v0}, Landroidx/drawerlayout/widget/DrawerLayout;->setClipToPadding(Z)V

    :cond_0
    return-void
.end method

.method private fullScreen(Landroid/app/Activity;)V
    .locals 2

    .line 278
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    .line 279
    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/high16 v1, 0x4000000

    .line 283
    invoke-virtual {p1, v1}, Landroid/view/Window;->clearFlags(I)V

    const/16 v1, 0x500

    .line 284
    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    const/high16 v0, -0x80000000

    .line 285
    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    const/4 v0, 0x0

    .line 286
    invoke-virtual {p1, v0}, Landroid/view/Window;->setStatusBarColor(I)V

    return-void
.end method

.method public static getActionBarHeight(Landroid/content/Context;)I
    .locals 4

    .line 166
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 167
    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const v2, 0x10102eb

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v0, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 168
    iget v0, v0, Landroid/util/TypedValue;->data:I

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/TypedValue;->complexToDimensionPixelSize(ILandroid/util/DisplayMetrics;)I

    move-result p0

    return p0
.end method

.method public static getStatusBarHeight(Landroid/app/Activity;)I
    .locals 4

    .line 149
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "dimen"

    const-string v2, "android"

    const-string v3, "status_bar_height"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_0

    .line 151
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 153
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "getStatusBarHeight"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return p0
.end method

.method public static setStatusTransparent_b(Landroid/app/Activity;)V
    .locals 2

    .line 339
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x500

    .line 342
    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 344
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 346
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    const/16 v0, 0x2400

    invoke-virtual {p0, v0}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void
.end method

.method public static setStatusTransparent_w(Landroid/app/Activity;)V
    .locals 3

    .line 309
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    .line 311
    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    const/high16 v1, 0x8000000

    .line 315
    iget v2, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/2addr v1, v2

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 316
    invoke-virtual {p0, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 318
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x700

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    const/high16 v0, -0x80000000

    .line 321
    invoke-virtual {p0, v0}, Landroid/view/Window;->addFlags(I)V

    const/4 v0, 0x0

    .line 322
    invoke-virtual {p0, v0}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 323
    invoke-virtual {p0, v0}, Landroid/view/Window;->setNavigationBarColor(I)V

    return-void
.end method

.method public static with(Landroid/app/Activity;)Lcom/igrs/statusBar/StatusBarUtils;
    .locals 1

    .line 39
    new-instance v0, Lcom/igrs/statusBar/StatusBarUtils;

    invoke-direct {v0, p0}, Lcom/igrs/statusBar/StatusBarUtils;-><init>(Landroid/app/Activity;)V

    return-object v0
.end method


# virtual methods
.method public clearActionBarShadow()Lcom/igrs/statusBar/StatusBarUtils;
    .locals 2

    .line 114
    iget-object v0, p0, Lcom/igrs/statusBar/StatusBarUtils;->mActivity:Landroid/app/Activity;

    check-cast v0, Landroidx/appcompat/app/AppCompatActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 116
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/ActionBar;->setElevation(F)V

    :cond_0
    return-object p0
.end method

.method public getColor()I
    .locals 1

    .line 43
    iget v0, p0, Lcom/igrs/statusBar/StatusBarUtils;->mColor:I

    return v0
.end method

.method public getDrawable()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/igrs/statusBar/StatusBarUtils;->mDrawable:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public init()V
    .locals 3

    .line 87
    iget-object v0, p0, Lcom/igrs/statusBar/StatusBarUtils;->mActivity:Landroid/app/Activity;

    invoke-direct {p0, v0}, Lcom/igrs/statusBar/StatusBarUtils;->fullScreen(Landroid/app/Activity;)V

    .line 88
    iget v0, p0, Lcom/igrs/statusBar/StatusBarUtils;->mColor:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 90
    iget-object v1, p0, Lcom/igrs/statusBar/StatusBarUtils;->mActivity:Landroid/app/Activity;

    invoke-direct {p0, v1, v0}, Lcom/igrs/statusBar/StatusBarUtils;->addStatusViewWithColor(Landroid/app/Activity;I)V

    .line 92
    :cond_0
    iget-object v0, p0, Lcom/igrs/statusBar/StatusBarUtils;->mDrawable:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_1

    .line 94
    iget-object v1, p0, Lcom/igrs/statusBar/StatusBarUtils;->mActivity:Landroid/app/Activity;

    invoke-direct {p0, v1, v0}, Lcom/igrs/statusBar/StatusBarUtils;->addStatusViewWithDrawble(Landroid/app/Activity;Landroid/graphics/drawable/Drawable;)V

    .line 96
    :cond_1
    invoke-virtual {p0}, Lcom/igrs/statusBar/StatusBarUtils;->isDrawerLayout()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 98
    iget-object v0, p0, Lcom/igrs/statusBar/StatusBarUtils;->mActivity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/igrs/statusBar/StatusBarUtils;->fitsSystemWindows(Landroid/app/Activity;)V

    .line 100
    :cond_2
    invoke-virtual {p0}, Lcom/igrs/statusBar/StatusBarUtils;->isActionBar()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 103
    iget-object v0, p0, Lcom/igrs/statusBar/StatusBarUtils;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 104
    iget-object v1, p0, Lcom/igrs/statusBar/StatusBarUtils;->mActivity:Landroid/app/Activity;

    invoke-static {v1}, Lcom/igrs/statusBar/StatusBarUtils;->getStatusBarHeight(Landroid/app/Activity;)I

    move-result v1

    iget-object v2, p0, Lcom/igrs/statusBar/StatusBarUtils;->mActivity:Landroid/app/Activity;

    invoke-static {v2}, Lcom/igrs/statusBar/StatusBarUtils;->getActionBarHeight(Landroid/content/Context;)I

    move-result v2

    add-int/2addr v1, v2

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1, v2, v2}, Landroid/view/ViewGroup;->setPadding(IIII)V

    :cond_3
    return-void
.end method

.method public isActionBar()Z
    .locals 1

    .line 65
    iget-boolean v0, p0, Lcom/igrs/statusBar/StatusBarUtils;->mIsActionBar:Z

    return v0
.end method

.method public isDrawerLayout()Z
    .locals 1

    .line 61
    iget-boolean v0, p0, Lcom/igrs/statusBar/StatusBarUtils;->mIsDrawerLayout:Z

    return v0
.end method

.method public setColor(I)Lcom/igrs/statusBar/StatusBarUtils;
    .locals 0

    .line 47
    iput p1, p0, Lcom/igrs/statusBar/StatusBarUtils;->mColor:I

    return-object p0
.end method

.method public setDrawable(Landroid/graphics/drawable/Drawable;)Lcom/igrs/statusBar/StatusBarUtils;
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/igrs/statusBar/StatusBarUtils;->mDrawable:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method public setDrawerLayoutContentId(ZI)Lcom/igrs/statusBar/StatusBarUtils;
    .locals 0

    .line 81
    iput-boolean p1, p0, Lcom/igrs/statusBar/StatusBarUtils;->mIsDrawerLayout:Z

    .line 82
    iput p2, p0, Lcom/igrs/statusBar/StatusBarUtils;->mContentResourseIdInDrawer:I

    return-object p0
.end method

.method public setIsActionBar(Z)Lcom/igrs/statusBar/StatusBarUtils;
    .locals 0

    .line 69
    iput-boolean p1, p0, Lcom/igrs/statusBar/StatusBarUtils;->mIsActionBar:Z

    return-object p0
.end method
