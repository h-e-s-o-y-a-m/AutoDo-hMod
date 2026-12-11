.class public Lcom/hjq/xtoast/draggable/SpringDraggable;
.super Lcom/hjq/xtoast/draggable/BaseDraggable;
.source "SpringDraggable.java"


# instance fields
.field private mMoveTouch:Z

.field private final mOrientation:I

.field private mViewDownX:F

.field private mViewDownY:F


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 28
    invoke-direct {p0, v0}, Lcom/hjq/xtoast/draggable/SpringDraggable;-><init>(I)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 1

    .line 31
    invoke-direct {p0}, Lcom/hjq/xtoast/draggable/BaseDraggable;-><init>()V

    .line 32
    iput p1, p0, Lcom/hjq/xtoast/draggable/SpringDraggable;->mOrientation:I

    if-eqz p1, :cond_1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    goto :goto_0

    .line 38
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "You cannot pass in directions other than horizontal or vertical"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    return-void
.end method

.method private startHorizontalAnimation(FFF)V
    .locals 2

    const/4 v0, 0x2

    new-array v0, v0, [F

    const/4 v1, 0x0

    aput p1, v0, v1

    const/4 p1, 0x1

    aput p2, v0, p1

    .line 122
    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    const-wide/16 v0, 0x1f4

    .line 123
    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 124
    new-instance p2, Lcom/hjq/xtoast/draggable/SpringDraggable$1;

    invoke-direct {p2, p0, p3}, Lcom/hjq/xtoast/draggable/SpringDraggable$1;-><init>(Lcom/hjq/xtoast/draggable/SpringDraggable;F)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 131
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method private startVerticalAnimation(FFF)V
    .locals 2

    const/4 v0, 0x2

    new-array v0, v0, [F

    const/4 v1, 0x0

    aput p2, v0, v1

    const/4 p2, 0x1

    aput p3, v0, p2

    .line 142
    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p2

    const-wide/16 v0, 0x1f4

    .line 143
    invoke-virtual {p2, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 144
    new-instance p3, Lcom/hjq/xtoast/draggable/SpringDraggable$2;

    invoke-direct {p3, p0, p1}, Lcom/hjq/xtoast/draggable/SpringDraggable$2;-><init>(Lcom/hjq/xtoast/draggable/SpringDraggable;F)V

    invoke-virtual {p2, p3}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 151
    invoke-virtual {p2}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 4

    .line 48
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_6

    const/4 v1, 0x1

    if-eq p1, v1, :cond_1

    const/4 v2, 0x2

    if-eq p1, v2, :cond_0

    const/4 v2, 0x3

    if-eq p1, v2, :cond_1

    goto/16 :goto_3

    .line 57
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    invoke-virtual {p0}, Lcom/hjq/xtoast/draggable/SpringDraggable;->getWindowInvisibleWidth()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr p1, v2

    .line 58
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v2

    invoke-virtual {p0}, Lcom/hjq/xtoast/draggable/SpringDraggable;->getWindowInvisibleHeight()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v2, v3

    .line 61
    iget v3, p0, Lcom/hjq/xtoast/draggable/SpringDraggable;->mViewDownX:F

    sub-float/2addr p1, v3

    iget v3, p0, Lcom/hjq/xtoast/draggable/SpringDraggable;->mViewDownY:F

    sub-float/2addr v2, v3

    invoke-virtual {p0, p1, v2}, Lcom/hjq/xtoast/draggable/SpringDraggable;->updateLocation(FF)V

    .line 63
    iget-boolean p1, p0, Lcom/hjq/xtoast/draggable/SpringDraggable;->mMoveTouch:Z

    if-nez p1, :cond_7

    iget p1, p0, Lcom/hjq/xtoast/draggable/SpringDraggable;->mViewDownX:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    iget v3, p0, Lcom/hjq/xtoast/draggable/SpringDraggable;->mViewDownY:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    invoke-virtual {p0, p1, v2, v3, p2}, Lcom/hjq/xtoast/draggable/SpringDraggable;->isTouchMove(FFFF)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 65
    iput-boolean v1, p0, Lcom/hjq/xtoast/draggable/SpringDraggable;->mMoveTouch:Z

    goto :goto_3

    .line 71
    :cond_1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    invoke-virtual {p0}, Lcom/hjq/xtoast/draggable/SpringDraggable;->getWindowInvisibleWidth()I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr p1, v0

    .line 72
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    invoke-virtual {p0}, Lcom/hjq/xtoast/draggable/SpringDraggable;->getWindowInvisibleHeight()I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr p2, v0

    .line 75
    iget v0, p0, Lcom/hjq/xtoast/draggable/SpringDraggable;->mOrientation:I

    const/4 v2, 0x0

    const/high16 v3, 0x40000000    # 2.0f

    if-eqz v0, :cond_4

    if-eq v0, v1, :cond_2

    goto :goto_2

    .line 93
    :cond_2
    invoke-virtual {p0}, Lcom/hjq/xtoast/draggable/SpringDraggable;->getWindowHeight()I

    move-result v0

    int-to-float v0, v0

    div-float v1, v0, v3

    cmpg-float v1, p2, v1

    if-gez v1, :cond_3

    goto :goto_0

    :cond_3
    move v2, v0

    .line 102
    :goto_0
    iget v0, p0, Lcom/hjq/xtoast/draggable/SpringDraggable;->mViewDownX:F

    sub-float/2addr p1, v0

    iget v0, p0, Lcom/hjq/xtoast/draggable/SpringDraggable;->mViewDownY:F

    sub-float/2addr p2, v0

    invoke-direct {p0, p1, p2, v2}, Lcom/hjq/xtoast/draggable/SpringDraggable;->startVerticalAnimation(FFF)V

    goto :goto_2

    .line 79
    :cond_4
    invoke-virtual {p0}, Lcom/hjq/xtoast/draggable/SpringDraggable;->getWindowWidth()I

    move-result v0

    int-to-float v0, v0

    div-float v1, v0, v3

    cmpg-float v1, p1, v1

    if-gez v1, :cond_5

    goto :goto_1

    :cond_5
    move v2, v0

    .line 88
    :goto_1
    iget v0, p0, Lcom/hjq/xtoast/draggable/SpringDraggable;->mViewDownX:F

    sub-float/2addr p1, v0

    sub-float/2addr v2, v0

    iget v0, p0, Lcom/hjq/xtoast/draggable/SpringDraggable;->mViewDownY:F

    sub-float/2addr p2, v0

    invoke-direct {p0, p1, v2, p2}, Lcom/hjq/xtoast/draggable/SpringDraggable;->startHorizontalAnimation(FFF)V

    .line 107
    :goto_2
    iget-boolean p1, p0, Lcom/hjq/xtoast/draggable/SpringDraggable;->mMoveTouch:Z

    return p1

    .line 51
    :cond_6
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iput p1, p0, Lcom/hjq/xtoast/draggable/SpringDraggable;->mViewDownX:F

    .line 52
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/hjq/xtoast/draggable/SpringDraggable;->mViewDownY:F

    .line 53
    iput-boolean v0, p0, Lcom/hjq/xtoast/draggable/SpringDraggable;->mMoveTouch:Z

    :cond_7
    :goto_3
    return v0
.end method
