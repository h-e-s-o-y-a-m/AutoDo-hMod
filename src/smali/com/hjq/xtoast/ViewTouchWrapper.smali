.class final Lcom/hjq/xtoast/ViewTouchWrapper;
.super Ljava/lang/Object;
.source "ViewTouchWrapper.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field private final mListener:Lcom/hjq/xtoast/XToast$OnTouchListener;

.field private final mToast:Lcom/hjq/xtoast/XToast;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/hjq/xtoast/XToast<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/hjq/xtoast/XToast;Lcom/hjq/xtoast/XToast$OnTouchListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/hjq/xtoast/XToast<",
            "*>;",
            "Lcom/hjq/xtoast/XToast$OnTouchListener;",
            ")V"
        }
    .end annotation

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-object p1, p0, Lcom/hjq/xtoast/ViewTouchWrapper;->mToast:Lcom/hjq/xtoast/XToast;

    .line 21
    iput-object p2, p0, Lcom/hjq/xtoast/ViewTouchWrapper;->mListener:Lcom/hjq/xtoast/XToast$OnTouchListener;

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2

    .line 28
    iget-object v0, p0, Lcom/hjq/xtoast/ViewTouchWrapper;->mListener:Lcom/hjq/xtoast/XToast$OnTouchListener;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 31
    :cond_0
    iget-object v1, p0, Lcom/hjq/xtoast/ViewTouchWrapper;->mToast:Lcom/hjq/xtoast/XToast;

    invoke-interface {v0, v1, p1, p2}, Lcom/hjq/xtoast/XToast$OnTouchListener;->onTouch(Lcom/hjq/xtoast/XToast;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
