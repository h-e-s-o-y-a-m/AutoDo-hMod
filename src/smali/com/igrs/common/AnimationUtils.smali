.class public final Lcom/igrs/common/AnimationUtils;
.super Ljava/lang/Object;
.source "AnimationUtils.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/igrs/common/AnimationUtils$AnimationState;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0004\n\u0002\u0010\t\n\u0002\u0008\u000b\u0008\u00c6\u0002\u0018\u00002\u00020\u0001:\u0001\u001dB\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u000e\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006J\u000e\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006J\u000e\u0010\u0008\u001a\u00020\u00042\u0006\u0010\t\u001a\u00020\u0006J>\u0010\n\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u000e2\u0006\u0010\u0010\u001a\u00020\u000e2\u0006\u0010\u0011\u001a\u00020\u000e2\u0006\u0010\u0012\u001a\u00020\u0013J\u000e\u0010\u0014\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006J\u001e\u0010\u0014\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0015\u001a\u00020\u000e2\u0006\u0010\u0016\u001a\u00020\u000eJ\u001e\u0010\u0017\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\u0012\u001a\u00020\u0013J.\u0010\u0018\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\u0019\u001a\u00020\u000e2\u0006\u0010\u001a\u001a\u00020\u000e2\u0006\u0010\u0012\u001a\u00020\u0013J0\u0010\u001b\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u00062\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\u0019\u001a\u00020\u000e2\u0006\u0010\u001a\u001a\u00020\u000e2\u0006\u0010\u0012\u001a\u00020\u0013J.\u0010\u001c\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\u0019\u001a\u00020\u000e2\u0006\u0010\u001a\u001a\u00020\u000e2\u0006\u0010\u0012\u001a\u00020\u0013\u00a8\u0006\u001e"
    }
    d2 = {
        "Lcom/igrs/common/AnimationUtils;",
        "",
        "()V",
        "cancelAnimation",
        "",
        "view",
        "Landroid/view/View;",
        "clearAnimation",
        "loadingAnim",
        "imgLoading",
        "scaleTransform",
        "state",
        "Lcom/igrs/common/AnimationUtils$AnimationState;",
        "fromX",
        "",
        "toX",
        "fromY",
        "toY",
        "duration",
        "",
        "setRotateAnimation",
        "startAngle",
        "endAngle",
        "showAndHiddenAnimation",
        "showLeftToRight",
        "start",
        "end",
        "showRightToLeft",
        "showUpToOrDFormDownAnimation",
        "AnimationState",
        "common-util-lib_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final INSTANCE:Lcom/igrs/common/AnimationUtils;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/igrs/common/AnimationUtils;

    invoke-direct {v0}, Lcom/igrs/common/AnimationUtils;-><init>()V

    sput-object v0, Lcom/igrs/common/AnimationUtils;->INSTANCE:Lcom/igrs/common/AnimationUtils;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final cancelAnimation(Landroid/view/View;)V
    .locals 1

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 69
    invoke-virtual {p1}, Landroid/view/View;->getAnimation()Landroid/view/animation/Animation;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 70
    invoke-virtual {p1}, Landroid/view/animation/Animation;->cancel()V

    :cond_0
    return-void
.end method

.method public final clearAnimation(Landroid/view/View;)V
    .locals 1

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 79
    invoke-virtual {p1}, Landroid/view/View;->getAnimation()Landroid/view/animation/Animation;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 80
    invoke-virtual {v0}, Landroid/view/animation/Animation;->cancel()V

    .line 81
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->clearAnimation()V

    return-void
.end method

.method public final loadingAnim(Landroid/view/View;)V
    .locals 9

    const-string v0, "imgLoading"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 263
    new-instance v0, Landroid/view/animation/AnimationSet;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/view/animation/AnimationSet;-><init>(Z)V

    .line 264
    new-instance v1, Landroid/view/animation/RotateAnimation;

    const/4 v3, 0x0

    const/high16 v4, 0x43b40000    # 360.0f

    const/4 v5, 0x1

    const/high16 v6, 0x3f000000    # 0.5f

    const/4 v7, 0x1

    const/high16 v8, 0x3f000000    # 0.5f

    move-object v2, v1

    invoke-direct/range {v2 .. v8}, Landroid/view/animation/RotateAnimation;-><init>(FFIFIF)V

    const-wide/16 v2, 0x320

    .line 272
    invoke-virtual {v1, v2, v3}, Landroid/view/animation/RotateAnimation;->setDuration(J)V

    .line 273
    new-instance v2, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v2}, Landroid/view/animation/LinearInterpolator;-><init>()V

    .line 274
    check-cast v2, Landroid/view/animation/Interpolator;

    invoke-virtual {v1, v2}, Landroid/view/animation/RotateAnimation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    const/16 v2, 0x2710

    .line 275
    invoke-virtual {v1, v2}, Landroid/view/animation/RotateAnimation;->setRepeatCount(I)V

    const/4 v2, 0x1

    .line 276
    invoke-virtual {v1, v2}, Landroid/view/animation/RotateAnimation;->setFillAfter(Z)V

    .line 277
    check-cast v1, Landroid/view/animation/Animation;

    invoke-virtual {v0, v1}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 278
    move-object v1, v0

    check-cast v1, Landroid/view/animation/Animation;

    invoke-virtual {p1, v1}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    .line 279
    invoke-virtual {v0}, Landroid/view/animation/AnimationSet;->start()V

    return-void
.end method

.method public final scaleTransform(Landroid/view/View;Lcom/igrs/common/AnimationUtils$AnimationState;FFFFJ)V
    .locals 1

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "state"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 243
    sget-object v0, Lcom/igrs/common/AnimationUtils$AnimationState;->STATE_SHOW:Lcom/igrs/common/AnimationUtils$AnimationState;

    if-ne p2, v0, :cond_0

    const/4 p2, 0x0

    .line 244
    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 245
    :cond_0
    sget-object v0, Lcom/igrs/common/AnimationUtils$AnimationState;->STATE_HIDDEN:Lcom/igrs/common/AnimationUtils$AnimationState;

    if-ne p2, v0, :cond_1

    const/16 p2, 0x8

    .line 246
    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    .line 248
    :cond_1
    :goto_0
    new-instance p2, Landroid/view/animation/ScaleAnimation;

    invoke-direct {p2, p3, p4, p5, p6}, Landroid/view/animation/ScaleAnimation;-><init>(FFFF)V

    .line 249
    invoke-virtual {p2, p7, p8}, Landroid/view/animation/ScaleAnimation;->setDuration(J)V

    const/4 p3, 0x1

    .line 250
    invoke-virtual {p2, p3}, Landroid/view/animation/ScaleAnimation;->setFillAfter(Z)V

    .line 251
    new-instance p3, Lcom/igrs/common/AnimationUtils$scaleTransform$1;

    invoke-direct {p3, p1}, Lcom/igrs/common/AnimationUtils$scaleTransform$1;-><init>(Landroid/view/View;)V

    check-cast p3, Landroid/view/animation/Animation$AnimationListener;

    invoke-virtual {p2, p3}, Landroid/view/animation/ScaleAnimation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 258
    move-object p3, p2

    check-cast p3, Landroid/view/animation/Animation;

    invoke-virtual {p1, p3}, Landroid/view/View;->setAnimation(Landroid/view/animation/Animation;)V

    .line 259
    invoke-virtual {p2}, Landroid/view/animation/ScaleAnimation;->start()V

    return-void
.end method

.method public final setRotateAnimation(Landroid/view/View;)V
    .locals 8

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 46
    new-instance v0, Landroid/view/animation/RotateAnimation;

    const/4 v2, 0x0

    const/high16 v3, 0x43b40000    # 360.0f

    const/4 v4, 0x1

    const/high16 v5, 0x3f000000    # 0.5f

    const/4 v6, 0x1

    const/high16 v7, 0x3f000000    # 0.5f

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Landroid/view/animation/RotateAnimation;-><init>(FFIFIF)V

    .line 54
    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    .line 55
    check-cast v1, Landroid/view/animation/Interpolator;

    invoke-virtual {v0, v1}, Landroid/view/animation/RotateAnimation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    const-wide/16 v1, 0x190

    .line 56
    invoke-virtual {v0, v1, v2}, Landroid/view/animation/RotateAnimation;->setDuration(J)V

    const/4 v1, -0x1

    .line 57
    invoke-virtual {v0, v1}, Landroid/view/animation/RotateAnimation;->setRepeatCount(I)V

    const/4 v1, 0x1

    .line 58
    invoke-virtual {v0, v1}, Landroid/view/animation/RotateAnimation;->setFillAfter(Z)V

    const-wide/16 v1, 0xa

    .line 59
    invoke-virtual {v0, v1, v2}, Landroid/view/animation/RotateAnimation;->setStartOffset(J)V

    .line 60
    check-cast v0, Landroid/view/animation/Animation;

    invoke-virtual {p1, v0}, Landroid/view/View;->setAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method public final setRotateAnimation(Landroid/view/View;FF)V
    .locals 8

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 24
    new-instance v0, Landroid/view/animation/RotateAnimation;

    const/4 v4, 0x1

    const/high16 v5, 0x3f000000    # 0.5f

    const/4 v6, 0x1

    const/high16 v7, 0x3f000000    # 0.5f

    move-object v1, v0

    move v2, p2

    move v3, p3

    invoke-direct/range {v1 .. v7}, Landroid/view/animation/RotateAnimation;-><init>(FFIFIF)V

    const-wide/16 p2, 0xc8

    .line 32
    invoke-virtual {v0, p2, p3}, Landroid/view/animation/RotateAnimation;->setDuration(J)V

    .line 33
    new-instance p2, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {p2}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    check-cast p2, Landroid/view/animation/Interpolator;

    invoke-virtual {v0, p2}, Landroid/view/animation/RotateAnimation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    const/4 p2, 0x0

    .line 34
    invoke-virtual {v0, p2}, Landroid/view/animation/RotateAnimation;->setRepeatCount(I)V

    const/4 p2, 0x1

    .line 35
    invoke-virtual {v0, p2}, Landroid/view/animation/RotateAnimation;->setFillAfter(Z)V

    const-wide/16 p2, 0x0

    .line 36
    invoke-virtual {v0, p2, p3}, Landroid/view/animation/RotateAnimation;->setStartOffset(J)V

    .line 37
    check-cast v0, Landroid/view/animation/Animation;

    invoke-virtual {p1, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method public final showAndHiddenAnimation(Landroid/view/View;Lcom/igrs/common/AnimationUtils$AnimationState;J)V
    .locals 4

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "state"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 99
    sget-object v0, Lcom/igrs/common/AnimationUtils$AnimationState;->STATE_SHOW:Lcom/igrs/common/AnimationUtils$AnimationState;

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    if-ne p2, v0, :cond_0

    const/4 p2, 0x0

    .line 101
    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    move v3, v2

    move v2, v1

    move v1, v3

    goto :goto_0

    .line 102
    :cond_0
    sget-object v0, Lcom/igrs/common/AnimationUtils$AnimationState;->STATE_HIDDEN:Lcom/igrs/common/AnimationUtils$AnimationState;

    if-ne p2, v0, :cond_1

    const/16 p2, 0x8

    .line 104
    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_1
    move v1, v2

    .line 106
    :goto_0
    new-instance p2, Landroid/view/animation/AlphaAnimation;

    invoke-direct {p2, v1, v2}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    .line 107
    invoke-virtual {p2, p3, p4}, Landroid/view/animation/AlphaAnimation;->setDuration(J)V

    const/4 p3, 0x1

    .line 108
    invoke-virtual {p2, p3}, Landroid/view/animation/AlphaAnimation;->setFillAfter(Z)V

    .line 109
    new-instance p3, Lcom/igrs/common/AnimationUtils$showAndHiddenAnimation$1;

    invoke-direct {p3, p1}, Lcom/igrs/common/AnimationUtils$showAndHiddenAnimation$1;-><init>(Landroid/view/View;)V

    check-cast p3, Landroid/view/animation/Animation$AnimationListener;

    invoke-virtual {p2, p3}, Landroid/view/animation/AlphaAnimation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 116
    move-object p3, p2

    check-cast p3, Landroid/view/animation/Animation;

    invoke-virtual {p1, p3}, Landroid/view/View;->setAnimation(Landroid/view/animation/Animation;)V

    .line 117
    invoke-virtual {p2}, Landroid/view/animation/AlphaAnimation;->start()V

    return-void
.end method

.method public final showLeftToRight(Landroid/view/View;Lcom/igrs/common/AnimationUtils$AnimationState;FFJ)V
    .locals 1

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "state"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 168
    sget-object v0, Lcom/igrs/common/AnimationUtils$AnimationState;->STATE_SHOW:Lcom/igrs/common/AnimationUtils$AnimationState;

    if-ne p2, v0, :cond_0

    const/4 p2, 0x0

    .line 169
    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 170
    :cond_0
    sget-object v0, Lcom/igrs/common/AnimationUtils$AnimationState;->STATE_HIDDEN:Lcom/igrs/common/AnimationUtils$AnimationState;

    if-ne p2, v0, :cond_1

    const/16 p2, 0x8

    .line 171
    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    .line 173
    :cond_1
    :goto_0
    new-instance p2, Landroid/view/animation/TranslateAnimation;

    const/4 v0, 0x0

    invoke-direct {p2, p3, p4, v0, v0}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 174
    invoke-virtual {p2, p5, p6}, Landroid/view/animation/TranslateAnimation;->setDuration(J)V

    const/4 p3, 0x1

    .line 175
    invoke-virtual {p2, p3}, Landroid/view/animation/TranslateAnimation;->setFillAfter(Z)V

    .line 176
    new-instance p3, Lcom/igrs/common/AnimationUtils$showLeftToRight$1;

    invoke-direct {p3, p1}, Lcom/igrs/common/AnimationUtils$showLeftToRight$1;-><init>(Landroid/view/View;)V

    check-cast p3, Landroid/view/animation/Animation$AnimationListener;

    invoke-virtual {p2, p3}, Landroid/view/animation/TranslateAnimation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 183
    move-object p3, p2

    check-cast p3, Landroid/view/animation/Animation;

    invoke-virtual {p1, p3}, Landroid/view/View;->setAnimation(Landroid/view/animation/Animation;)V

    .line 184
    invoke-virtual {p2}, Landroid/view/animation/TranslateAnimation;->start()V

    return-void
.end method

.method public final showRightToLeft(Landroid/view/View;Lcom/igrs/common/AnimationUtils$AnimationState;FFJ)V
    .locals 1

    const-string v0, "state"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    if-nez p1, :cond_0

    return-void

    .line 205
    :cond_0
    :try_start_0
    sget-object v0, Lcom/igrs/common/AnimationUtils$AnimationState;->STATE_SHOW:Lcom/igrs/common/AnimationUtils$AnimationState;

    if-ne p2, v0, :cond_1

    const/4 p2, 0x0

    .line 206
    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 207
    :cond_1
    sget-object v0, Lcom/igrs/common/AnimationUtils$AnimationState;->STATE_HIDDEN:Lcom/igrs/common/AnimationUtils$AnimationState;

    if-ne p2, v0, :cond_2

    const/16 p2, 0x8

    .line 208
    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 212
    :catch_0
    :cond_2
    :goto_0
    new-instance p2, Landroid/view/animation/TranslateAnimation;

    const/4 v0, 0x0

    invoke-direct {p2, p3, p4, v0, v0}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 213
    invoke-virtual {p2, p5, p6}, Landroid/view/animation/TranslateAnimation;->setDuration(J)V

    const/4 p3, 0x1

    .line 214
    invoke-virtual {p2, p3}, Landroid/view/animation/TranslateAnimation;->setFillAfter(Z)V

    .line 215
    new-instance p3, Lcom/igrs/common/AnimationUtils$showRightToLeft$1;

    invoke-direct {p3, p1}, Lcom/igrs/common/AnimationUtils$showRightToLeft$1;-><init>(Landroid/view/View;)V

    check-cast p3, Landroid/view/animation/Animation$AnimationListener;

    invoke-virtual {p2, p3}, Landroid/view/animation/TranslateAnimation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 222
    move-object p3, p2

    check-cast p3, Landroid/view/animation/Animation;

    invoke-virtual {p1, p3}, Landroid/view/View;->setAnimation(Landroid/view/animation/Animation;)V

    .line 223
    invoke-virtual {p2}, Landroid/view/animation/TranslateAnimation;->start()V

    return-void
.end method

.method public final showUpToOrDFormDownAnimation(Landroid/view/View;Lcom/igrs/common/AnimationUtils$AnimationState;FFJ)V
    .locals 1

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "state"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 134
    sget-object v0, Lcom/igrs/common/AnimationUtils$AnimationState;->STATE_SHOW:Lcom/igrs/common/AnimationUtils$AnimationState;

    if-ne p2, v0, :cond_0

    const/4 p2, 0x0

    .line 135
    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 136
    :cond_0
    sget-object v0, Lcom/igrs/common/AnimationUtils$AnimationState;->STATE_HIDDEN:Lcom/igrs/common/AnimationUtils$AnimationState;

    if-ne p2, v0, :cond_1

    const/16 p2, 0x8

    .line 137
    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    .line 139
    :cond_1
    :goto_0
    new-instance p2, Landroid/view/animation/TranslateAnimation;

    const/4 v0, 0x0

    invoke-direct {p2, v0, v0, p3, p4}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 140
    invoke-virtual {p2, p5, p6}, Landroid/view/animation/TranslateAnimation;->setDuration(J)V

    const/4 p3, 0x1

    .line 141
    invoke-virtual {p2, p3}, Landroid/view/animation/TranslateAnimation;->setFillAfter(Z)V

    .line 142
    new-instance p3, Lcom/igrs/common/AnimationUtils$showUpToOrDFormDownAnimation$1;

    invoke-direct {p3, p1}, Lcom/igrs/common/AnimationUtils$showUpToOrDFormDownAnimation$1;-><init>(Landroid/view/View;)V

    check-cast p3, Landroid/view/animation/Animation$AnimationListener;

    invoke-virtual {p2, p3}, Landroid/view/animation/TranslateAnimation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 149
    move-object p3, p2

    check-cast p3, Landroid/view/animation/Animation;

    invoke-virtual {p1, p3}, Landroid/view/View;->setAnimation(Landroid/view/animation/Animation;)V

    .line 150
    invoke-virtual {p2}, Landroid/view/animation/TranslateAnimation;->start()V

    return-void
.end method
