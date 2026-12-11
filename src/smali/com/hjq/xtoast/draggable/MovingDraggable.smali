.class public Lcom/hjq/xtoast/draggable/MovingDraggable;
.super Lcom/hjq/xtoast/draggable/BaseDraggable;
.source "MovingDraggable.java"


# instance fields
.field private mMoveTouch:Z

.field private mViewDownX:F

.field private mViewDownY:F


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Lcom/hjq/xtoast/draggable/BaseDraggable;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 4

    .line 25
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    const/4 v1, 0x1

    if-eq p1, v1, :cond_1

    const/4 v2, 0x2

    if-eq p1, v2, :cond_0

    const/4 p2, 0x3

    if-eq p1, p2, :cond_1

    goto :goto_0

    .line 34
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    invoke-virtual {p0}, Lcom/hjq/xtoast/draggable/MovingDraggable;->getWindowInvisibleWidth()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr p1, v2

    .line 35
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v2

    invoke-virtual {p0}, Lcom/hjq/xtoast/draggable/MovingDraggable;->getWindowInvisibleHeight()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v2, v3

    .line 38
    iget v3, p0, Lcom/hjq/xtoast/draggable/MovingDraggable;->mViewDownX:F

    sub-float/2addr p1, v3

    iget v3, p0, Lcom/hjq/xtoast/draggable/MovingDraggable;->mViewDownY:F

    sub-float/2addr v2, v3

    invoke-virtual {p0, p1, v2}, Lcom/hjq/xtoast/draggable/MovingDraggable;->updateLocation(FF)V

    .line 40
    iget-boolean p1, p0, Lcom/hjq/xtoast/draggable/MovingDraggable;->mMoveTouch:Z

    if-nez p1, :cond_3

    iget p1, p0, Lcom/hjq/xtoast/draggable/MovingDraggable;->mViewDownX:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    iget v3, p0, Lcom/hjq/xtoast/draggable/MovingDraggable;->mViewDownY:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    invoke-virtual {p0, p1, v2, v3, p2}, Lcom/hjq/xtoast/draggable/MovingDraggable;->isTouchMove(FFFF)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 42
    iput-boolean v1, p0, Lcom/hjq/xtoast/draggable/MovingDraggable;->mMoveTouch:Z

    goto :goto_0

    .line 47
    :cond_1
    iget-boolean p1, p0, Lcom/hjq/xtoast/draggable/MovingDraggable;->mMoveTouch:Z

    return p1

    .line 28
    :cond_2
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iput p1, p0, Lcom/hjq/xtoast/draggable/MovingDraggable;->mViewDownX:F

    .line 29
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/hjq/xtoast/draggable/MovingDraggable;->mViewDownY:F

    .line 30
    iput-boolean v0, p0, Lcom/hjq/xtoast/draggable/MovingDraggable;->mMoveTouch:Z

    :cond_3
    :goto_0
    return v0
.end method
