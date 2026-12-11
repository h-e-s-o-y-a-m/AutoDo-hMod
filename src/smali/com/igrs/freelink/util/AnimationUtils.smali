.class public Lcom/igrs/freelink/util/AnimationUtils;
.super Ljava/lang/Object;
.source "AnimationUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/igrs/freelink/util/AnimationUtils$AnimationState;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static cancelAnimation(Landroid/view/View;)V
    .locals 0

    .line 61
    invoke-virtual {p0}, Landroid/view/View;->getAnimation()Landroid/view/animation/Animation;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 63
    invoke-virtual {p0}, Landroid/view/animation/Animation;->cancel()V

    :cond_0
    return-void
.end method

.method public static clearAnimation(Landroid/view/View;)V
    .locals 0

    .line 73
    invoke-virtual {p0}, Landroid/view/View;->clearAnimation()V

    return-void
.end method

.method public static loadingAnim(Landroid/view/View;I)V
    .locals 9

    .line 275
    new-instance p1, Landroid/view/animation/AnimationSet;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Landroid/view/animation/AnimationSet;-><init>(Z)V

    .line 276
    new-instance v8, Landroid/view/animation/RotateAnimation;

    const/4 v2, 0x0

    const v3, 0x43b38000    # 359.0f

    const/4 v4, 0x1

    const v5, 0x3f0ccccd    # 0.55f

    const/4 v6, 0x1

    const/high16 v7, 0x3f000000    # 0.5f

    move-object v1, v8

    invoke-direct/range {v1 .. v7}, Landroid/view/animation/RotateAnimation;-><init>(FFIFIF)V

    const-wide/16 v1, 0x3e8

    .line 284
    invoke-virtual {v8, v1, v2}, Landroid/view/animation/RotateAnimation;->setDuration(J)V

    .line 285
    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    .line 286
    invoke-virtual {v8, v1}, Landroid/view/animation/RotateAnimation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    .line 288
    invoke-virtual {v8, v0}, Landroid/view/animation/RotateAnimation;->setFillAfter(Z)V

    .line 289
    invoke-virtual {p1, v8}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 290
    invoke-virtual {p0, v8}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    .line 291
    invoke-virtual {v8}, Landroid/view/animation/RotateAnimation;->start()V

    return-void
.end method

.method public static scaleTransform(Landroid/view/View;Lcom/igrs/freelink/util/AnimationUtils$AnimationState;FFFFJ)V
    .locals 1

    .line 246
    sget-object v0, Lcom/igrs/freelink/util/AnimationUtils$AnimationState;->STATE_SHOW:Lcom/igrs/freelink/util/AnimationUtils$AnimationState;

    if-ne p1, v0, :cond_0

    const/4 p1, 0x0

    .line 247
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 249
    :cond_0
    sget-object v0, Lcom/igrs/freelink/util/AnimationUtils$AnimationState;->STATE_HIDDEN:Lcom/igrs/freelink/util/AnimationUtils$AnimationState;

    if-ne p1, v0, :cond_1

    const/16 p1, 0x8

    .line 250
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 252
    :cond_1
    :goto_0
    new-instance p1, Landroid/view/animation/ScaleAnimation;

    invoke-direct {p1, p2, p3, p4, p5}, Landroid/view/animation/ScaleAnimation;-><init>(FFFF)V

    .line 253
    invoke-virtual {p1, p6, p7}, Landroid/view/animation/ScaleAnimation;->setDuration(J)V

    const/4 p2, 0x1

    .line 254
    invoke-virtual {p1, p2}, Landroid/view/animation/ScaleAnimation;->setFillAfter(Z)V

    .line 255
    new-instance p2, Lcom/igrs/freelink/util/AnimationUtils$5;

    invoke-direct {p2, p0}, Lcom/igrs/freelink/util/AnimationUtils$5;-><init>(Landroid/view/View;)V

    invoke-virtual {p1, p2}, Landroid/view/animation/ScaleAnimation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 270
    invoke-virtual {p0, p1}, Landroid/view/View;->setAnimation(Landroid/view/animation/Animation;)V

    .line 271
    invoke-virtual {p1}, Landroid/view/animation/ScaleAnimation;->start()V

    return-void
.end method

.method public static setRotateAnimation(Landroid/view/View;)V
    .locals 8

    .line 44
    new-instance v7, Landroid/view/animation/RotateAnimation;

    const/4 v1, 0x0

    const/high16 v2, 0x43b40000    # 360.0f

    const/4 v3, 0x1

    const/high16 v4, 0x3f000000    # 0.5f

    const/4 v5, 0x1

    const/high16 v6, 0x3f000000    # 0.5f

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Landroid/view/animation/RotateAnimation;-><init>(FFIFIF)V

    .line 45
    new-instance v0, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v0}, Landroid/view/animation/LinearInterpolator;-><init>()V

    .line 46
    invoke-virtual {v7, v0}, Landroid/view/animation/RotateAnimation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    const-wide/16 v0, 0x320

    .line 47
    invoke-virtual {v7, v0, v1}, Landroid/view/animation/RotateAnimation;->setDuration(J)V

    const/4 v0, -0x1

    .line 48
    invoke-virtual {v7, v0}, Landroid/view/animation/RotateAnimation;->setRepeatCount(I)V

    const/4 v0, 0x1

    .line 49
    invoke-virtual {v7, v0}, Landroid/view/animation/RotateAnimation;->setFillAfter(Z)V

    const-wide/16 v0, 0xa

    .line 50
    invoke-virtual {v7, v0, v1}, Landroid/view/animation/RotateAnimation;->setStartOffset(J)V

    .line 51
    invoke-virtual {p0, v7}, Landroid/view/View;->setAnimation(Landroid/view/animation/Animation;)V

    .line 52
    invoke-virtual {v7}, Landroid/view/animation/RotateAnimation;->start()V

    return-void
.end method

.method public static setRotateAnimation(Landroid/view/View;FF)V
    .locals 8

    .line 23
    new-instance v7, Landroid/view/animation/RotateAnimation;

    const/4 v3, 0x1

    const/high16 v4, 0x3f000000    # 0.5f

    const/4 v5, 0x1

    const/high16 v6, 0x3f000000    # 0.5f

    move-object v0, v7

    move v1, p1

    move v2, p2

    invoke-direct/range {v0 .. v6}, Landroid/view/animation/RotateAnimation;-><init>(FFIFIF)V

    const-wide/16 p1, 0xc8

    .line 30
    invoke-virtual {v7, p1, p2}, Landroid/view/animation/RotateAnimation;->setDuration(J)V

    .line 31
    new-instance p1, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {p1}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    invoke-virtual {v7, p1}, Landroid/view/animation/RotateAnimation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    const/4 p1, 0x0

    .line 32
    invoke-virtual {v7, p1}, Landroid/view/animation/RotateAnimation;->setRepeatCount(I)V

    const/4 p1, 0x1

    .line 33
    invoke-virtual {v7, p1}, Landroid/view/animation/RotateAnimation;->setFillAfter(Z)V

    const-wide/16 p1, 0x0

    .line 34
    invoke-virtual {v7, p1, p2}, Landroid/view/animation/RotateAnimation;->setStartOffset(J)V

    .line 35
    invoke-virtual {p0, v7}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method public static showAndHiddenAnimation(Landroid/view/View;Lcom/igrs/freelink/util/AnimationUtils$AnimationState;J)V
    .locals 4

    .line 92
    sget-object v0, Lcom/igrs/freelink/util/AnimationUtils$AnimationState;->STATE_SHOW:Lcom/igrs/freelink/util/AnimationUtils$AnimationState;

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    if-ne p1, v0, :cond_0

    const/4 p1, 0x0

    .line 94
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    move v3, v2

    move v2, v1

    move v1, v3

    goto :goto_0

    .line 95
    :cond_0
    sget-object v0, Lcom/igrs/freelink/util/AnimationUtils$AnimationState;->STATE_HIDDEN:Lcom/igrs/freelink/util/AnimationUtils$AnimationState;

    if-ne p1, v0, :cond_1

    const/16 p1, 0x8

    .line 97
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_1
    move v1, v2

    .line 99
    :goto_0
    new-instance p1, Landroid/view/animation/AlphaAnimation;

    invoke-direct {p1, v1, v2}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    .line 100
    invoke-virtual {p1, p2, p3}, Landroid/view/animation/AlphaAnimation;->setDuration(J)V

    const/4 p2, 0x1

    .line 101
    invoke-virtual {p1, p2}, Landroid/view/animation/AlphaAnimation;->setFillAfter(Z)V

    .line 102
    new-instance p2, Lcom/igrs/freelink/util/AnimationUtils$1;

    invoke-direct {p2, p0}, Lcom/igrs/freelink/util/AnimationUtils$1;-><init>(Landroid/view/View;)V

    invoke-virtual {p1, p2}, Landroid/view/animation/AlphaAnimation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 117
    invoke-virtual {p0, p1}, Landroid/view/View;->setAnimation(Landroid/view/animation/Animation;)V

    .line 118
    invoke-virtual {p1}, Landroid/view/animation/AlphaAnimation;->start()V

    return-void
.end method

.method public static showLeftToRight(Landroid/view/View;Lcom/igrs/freelink/util/AnimationUtils$AnimationState;FFJ)V
    .locals 1

    .line 166
    sget-object v0, Lcom/igrs/freelink/util/AnimationUtils$AnimationState;->STATE_SHOW:Lcom/igrs/freelink/util/AnimationUtils$AnimationState;

    if-ne p1, v0, :cond_0

    const/4 p1, 0x0

    .line 167
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 169
    :cond_0
    sget-object v0, Lcom/igrs/freelink/util/AnimationUtils$AnimationState;->STATE_HIDDEN:Lcom/igrs/freelink/util/AnimationUtils$AnimationState;

    if-ne p1, v0, :cond_1

    const/16 p1, 0x8

    .line 170
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 172
    :cond_1
    :goto_0
    new-instance p1, Landroid/view/animation/TranslateAnimation;

    const/4 v0, 0x0

    invoke-direct {p1, p2, p3, v0, v0}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 173
    invoke-virtual {p1, p4, p5}, Landroid/view/animation/TranslateAnimation;->setDuration(J)V

    const/4 p2, 0x1

    .line 174
    invoke-virtual {p1, p2}, Landroid/view/animation/TranslateAnimation;->setFillAfter(Z)V

    .line 175
    new-instance p2, Lcom/igrs/freelink/util/AnimationUtils$3;

    invoke-direct {p2, p0}, Lcom/igrs/freelink/util/AnimationUtils$3;-><init>(Landroid/view/View;)V

    invoke-virtual {p1, p2}, Landroid/view/animation/TranslateAnimation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 190
    invoke-virtual {p0, p1}, Landroid/view/View;->setAnimation(Landroid/view/animation/Animation;)V

    .line 191
    invoke-virtual {p1}, Landroid/view/animation/TranslateAnimation;->start()V

    return-void
.end method

.method public static showRightToLeft(Landroid/view/View;Lcom/igrs/freelink/util/AnimationUtils$AnimationState;FFJ)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    .line 206
    :cond_0
    :try_start_0
    sget-object v0, Lcom/igrs/freelink/util/AnimationUtils$AnimationState;->STATE_SHOW:Lcom/igrs/freelink/util/AnimationUtils$AnimationState;

    if-ne p1, v0, :cond_1

    const/4 p1, 0x0

    .line 207
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 209
    :cond_1
    sget-object v0, Lcom/igrs/freelink/util/AnimationUtils$AnimationState;->STATE_HIDDEN:Lcom/igrs/freelink/util/AnimationUtils$AnimationState;

    if-ne p1, v0, :cond_2

    const/16 p1, 0x8

    .line 210
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 215
    :catch_0
    :cond_2
    :goto_0
    new-instance p1, Landroid/view/animation/TranslateAnimation;

    const/4 v0, 0x0

    invoke-direct {p1, p2, p3, v0, v0}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 216
    invoke-virtual {p1, p4, p5}, Landroid/view/animation/TranslateAnimation;->setDuration(J)V

    const/4 p2, 0x1

    .line 217
    invoke-virtual {p1, p2}, Landroid/view/animation/TranslateAnimation;->setFillAfter(Z)V

    .line 218
    new-instance p2, Lcom/igrs/freelink/util/AnimationUtils$4;

    invoke-direct {p2, p0}, Lcom/igrs/freelink/util/AnimationUtils$4;-><init>(Landroid/view/View;)V

    invoke-virtual {p1, p2}, Landroid/view/animation/TranslateAnimation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 233
    invoke-virtual {p0, p1}, Landroid/view/View;->setAnimation(Landroid/view/animation/Animation;)V

    .line 234
    invoke-virtual {p1}, Landroid/view/animation/TranslateAnimation;->start()V

    return-void
.end method

.method public static showUpToOrDFormDownAnimation(Landroid/view/View;Lcom/igrs/freelink/util/AnimationUtils$AnimationState;FFJ)V
    .locals 1

    .line 129
    sget-object v0, Lcom/igrs/freelink/util/AnimationUtils$AnimationState;->STATE_SHOW:Lcom/igrs/freelink/util/AnimationUtils$AnimationState;

    if-ne p1, v0, :cond_0

    const/4 p1, 0x0

    .line 130
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 132
    :cond_0
    sget-object v0, Lcom/igrs/freelink/util/AnimationUtils$AnimationState;->STATE_HIDDEN:Lcom/igrs/freelink/util/AnimationUtils$AnimationState;

    if-ne p1, v0, :cond_1

    const/16 p1, 0x8

    .line 133
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 135
    :cond_1
    :goto_0
    new-instance p1, Landroid/view/animation/TranslateAnimation;

    const/4 v0, 0x0

    invoke-direct {p1, v0, v0, p2, p3}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 136
    invoke-virtual {p1, p4, p5}, Landroid/view/animation/TranslateAnimation;->setDuration(J)V

    const/4 p2, 0x1

    .line 137
    invoke-virtual {p1, p2}, Landroid/view/animation/TranslateAnimation;->setFillAfter(Z)V

    .line 138
    new-instance p2, Lcom/igrs/freelink/util/AnimationUtils$2;

    invoke-direct {p2, p0}, Lcom/igrs/freelink/util/AnimationUtils$2;-><init>(Landroid/view/View;)V

    invoke-virtual {p1, p2}, Landroid/view/animation/TranslateAnimation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 153
    invoke-virtual {p0, p1}, Landroid/view/View;->setAnimation(Landroid/view/animation/Animation;)V

    .line 154
    invoke-virtual {p1}, Landroid/view/animation/TranslateAnimation;->start()V

    return-void
.end method
