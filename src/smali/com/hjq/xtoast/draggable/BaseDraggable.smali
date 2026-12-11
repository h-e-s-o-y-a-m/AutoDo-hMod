.class public abstract Lcom/hjq/xtoast/draggable/BaseDraggable;
.super Ljava/lang/Object;
.source "BaseDraggable.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field private mDecorView:Landroid/view/View;

.field private mToast:Lcom/hjq/xtoast/XToast;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/hjq/xtoast/XToast<",
            "*>;"
        }
    .end annotation
.end field

.field private mWindowManager:Landroid/view/WindowManager;

.field private mWindowParams:Landroid/view/WindowManager$LayoutParams;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method protected getRootView()Landroid/view/View;
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/hjq/xtoast/draggable/BaseDraggable;->mDecorView:Landroid/view/View;

    return-object v0
.end method

.method protected getScaledTouchSlop()F
    .locals 3

    .line 142
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v1, v2, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    return v0
.end method

.method protected getWindowHeight()I
    .locals 2

    .line 66
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 67
    invoke-virtual {p0}, Lcom/hjq/xtoast/draggable/BaseDraggable;->getRootView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    .line 68
    iget v1, v0, Landroid/graphics/Rect;->bottom:I

    iget v0, v0, Landroid/graphics/Rect;->top:I

    sub-int/2addr v1, v0

    return v1
.end method

.method protected getWindowInvisibleHeight()I
    .locals 2

    .line 84
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 85
    iget-object v1, p0, Lcom/hjq/xtoast/draggable/BaseDraggable;->mDecorView:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    .line 86
    iget v0, v0, Landroid/graphics/Rect;->top:I

    return v0
.end method

.method protected getWindowInvisibleWidth()I
    .locals 2

    .line 75
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 76
    iget-object v1, p0, Lcom/hjq/xtoast/draggable/BaseDraggable;->mDecorView:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    .line 77
    iget v0, v0, Landroid/graphics/Rect;->left:I

    return v0
.end method

.method protected getWindowManager()Landroid/view/WindowManager;
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/hjq/xtoast/draggable/BaseDraggable;->mWindowManager:Landroid/view/WindowManager;

    return-object v0
.end method

.method protected getWindowParams()Landroid/view/WindowManager$LayoutParams;
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/hjq/xtoast/draggable/BaseDraggable;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    return-object v0
.end method

.method protected getWindowWidth()I
    .locals 2

    .line 57
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 58
    invoke-virtual {p0}, Lcom/hjq/xtoast/draggable/BaseDraggable;->getRootView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    .line 59
    iget v1, v0, Landroid/graphics/Rect;->right:I

    iget v0, v0, Landroid/graphics/Rect;->left:I

    sub-int/2addr v1, v0

    return v1
.end method

.method protected getXToast()Lcom/hjq/xtoast/XToast;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/hjq/xtoast/XToast<",
            "*>;"
        }
    .end annotation

    .line 38
    iget-object v0, p0, Lcom/hjq/xtoast/draggable/BaseDraggable;->mToast:Lcom/hjq/xtoast/XToast;

    return-object v0
.end method

.method protected isTouchMove(FFFF)Z
    .locals 1

    .line 134
    invoke-virtual {p0}, Lcom/hjq/xtoast/draggable/BaseDraggable;->getScaledTouchSlop()F

    move-result v0

    sub-float/2addr p1, p2

    .line 135
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpl-float p1, p1, v0

    if-gez p1, :cond_1

    sub-float/2addr p3, p4

    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpl-float p1, p1, v0

    if-ltz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method public start(Lcom/hjq/xtoast/XToast;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/hjq/xtoast/XToast<",
            "*>;)V"
        }
    .end annotation

    .line 29
    iput-object p1, p0, Lcom/hjq/xtoast/draggable/BaseDraggable;->mToast:Lcom/hjq/xtoast/XToast;

    .line 30
    invoke-virtual {p1}, Lcom/hjq/xtoast/XToast;->getDecorView()Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/hjq/xtoast/draggable/BaseDraggable;->mDecorView:Landroid/view/View;

    .line 31
    invoke-virtual {p1}, Lcom/hjq/xtoast/XToast;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    iput-object v0, p0, Lcom/hjq/xtoast/draggable/BaseDraggable;->mWindowManager:Landroid/view/WindowManager;

    .line 32
    invoke-virtual {p1}, Lcom/hjq/xtoast/XToast;->getWindowParams()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    iput-object p1, p0, Lcom/hjq/xtoast/draggable/BaseDraggable;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    .line 34
    iget-object p1, p0, Lcom/hjq/xtoast/draggable/BaseDraggable;->mDecorView:Landroid/view/View;

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method protected updateLocation(FF)V
    .locals 0

    float-to-int p1, p1

    float-to-int p2, p2

    .line 96
    invoke-virtual {p0, p1, p2}, Lcom/hjq/xtoast/draggable/BaseDraggable;->updateLocation(II)V

    return-void
.end method

.method protected updateLocation(II)V
    .locals 2

    .line 106
    iget-object v0, p0, Lcom/hjq/xtoast/draggable/BaseDraggable;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    const v1, 0x800033

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/hjq/xtoast/draggable/BaseDraggable;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    if-ne v0, p1, :cond_0

    iget-object v0, p0, Lcom/hjq/xtoast/draggable/BaseDraggable;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    if-ne v0, p2, :cond_0

    return-void

    .line 110
    :cond_0
    iget-object v0, p0, Lcom/hjq/xtoast/draggable/BaseDraggable;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 111
    iget-object p1, p0, Lcom/hjq/xtoast/draggable/BaseDraggable;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 113
    iget-object p1, p0, Lcom/hjq/xtoast/draggable/BaseDraggable;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iput v1, p1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 115
    :try_start_0
    iget-object p1, p0, Lcom/hjq/xtoast/draggable/BaseDraggable;->mWindowManager:Landroid/view/WindowManager;

    iget-object p2, p0, Lcom/hjq/xtoast/draggable/BaseDraggable;->mDecorView:Landroid/view/View;

    iget-object v0, p0, Lcom/hjq/xtoast/draggable/BaseDraggable;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, p2, v0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 119
    invoke-virtual {p1}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    :goto_0
    return-void
.end method
