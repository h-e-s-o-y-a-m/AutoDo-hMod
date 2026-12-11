.class public Lcom/hjq/xtoast/XToast;
.super Ljava/lang/Object;
.source "XToast.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hjq/xtoast/XToast$OnLifecycle;,
        Lcom/hjq/xtoast/XToast$OnTouchListener;,
        Lcom/hjq/xtoast/XToast$OnLongClickListener;,
        Lcom/hjq/xtoast/XToast$OnClickListener;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<X:",
        "Lcom/hjq/xtoast/XToast<",
        "*>;>",
        "Ljava/lang/Object;",
        "Ljava/lang/Runnable;"
    }
.end annotation


# static fields
.field private static final HANDLER:Landroid/os/Handler;


# instance fields
.field private mContext:Landroid/content/Context;

.field private mDecorView:Landroid/view/ViewGroup;

.field private mDraggable:Lcom/hjq/xtoast/draggable/BaseDraggable;

.field private mDuration:I

.field private mLifecycle:Lcom/hjq/xtoast/ActivityLifecycle;

.field private mListener:Lcom/hjq/xtoast/XToast$OnLifecycle;

.field private mShowing:Z

.field private mWindowManager:Landroid/view/WindowManager;

.field private mWindowParams:Landroid/view/WindowManager$LayoutParams;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 41
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/hjq/xtoast/XToast;->HANDLER:Landroid/os/Handler;

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;)V
    .locals 2

    .line 67
    invoke-direct {p0, p1}, Lcom/hjq/xtoast/XToast;-><init>(Landroid/content/Context;)V

    .line 69
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/16 v1, 0x400

    and-int/2addr v0, v1

    if-nez v0, :cond_0

    .line 70
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v0

    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_1

    .line 73
    :cond_0
    invoke-virtual {p0, v1}, Lcom/hjq/xtoast/XToast;->addWindowFlags(I)Lcom/hjq/xtoast/XToast;

    .line 77
    :cond_1
    new-instance v0, Lcom/hjq/xtoast/ActivityLifecycle;

    invoke-direct {v0, p0, p1}, Lcom/hjq/xtoast/ActivityLifecycle;-><init>(Lcom/hjq/xtoast/XToast;Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/hjq/xtoast/XToast;->mLifecycle:Lcom/hjq/xtoast/ActivityLifecycle;

    return-void
.end method

.method public constructor <init>(Landroid/app/Application;)V
    .locals 0

    .line 84
    invoke-direct {p0, p1}, Lcom/hjq/xtoast/XToast;-><init>(Landroid/content/Context;)V

    const/16 p1, 0x7f6

    .line 88
    invoke-virtual {p0, p1}, Lcom/hjq/xtoast/XToast;->setWindowType(I)Lcom/hjq/xtoast/XToast;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 94
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 95
    iput-object p1, p0, Lcom/hjq/xtoast/XToast;->mContext:Landroid/content/Context;

    .line 96
    new-instance v0, Lcom/hjq/xtoast/WindowLayout;

    invoke-direct {v0, p1}, Lcom/hjq/xtoast/WindowLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/hjq/xtoast/XToast;->mDecorView:Landroid/view/ViewGroup;

    const-string v0, "window"

    .line 97
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowManager:Landroid/view/WindowManager;

    .line 99
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {v0}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    iput-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    const/4 v1, -0x2

    .line 100
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 101
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 102
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    const/4 v1, -0x3

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->format:I

    .line 103
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    const v1, 0x1030004

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I

    .line 104
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Landroid/view/WindowManager$LayoutParams;->packageName:Ljava/lang/String;

    .line 107
    iget-object p1, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v0, 0x28

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->flags:I

    return-void
.end method

.method private setOnClickListener(Landroid/view/View;Lcom/hjq/xtoast/XToast$OnClickListener;)Lcom/hjq/xtoast/XToast;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Lcom/hjq/xtoast/XToast$OnClickListener<",
            "+",
            "Landroid/view/View;",
            ">;)TX;"
        }
    .end annotation

    const/16 v0, 0x10

    .line 966
    invoke-virtual {p0, v0}, Lcom/hjq/xtoast/XToast;->clearWindowFlags(I)Lcom/hjq/xtoast/XToast;

    const/4 v0, 0x1

    .line 968
    invoke-virtual {p1, v0}, Landroid/view/View;->setClickable(Z)V

    .line 969
    new-instance v0, Lcom/hjq/xtoast/ViewClickWrapper;

    invoke-direct {v0, p0, p2}, Lcom/hjq/xtoast/ViewClickWrapper;-><init>(Lcom/hjq/xtoast/XToast;Lcom/hjq/xtoast/XToast$OnClickListener;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p0
.end method

.method private setOnLongClickListener(Landroid/view/View;Lcom/hjq/xtoast/XToast$OnLongClickListener;)Lcom/hjq/xtoast/XToast;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Lcom/hjq/xtoast/XToast$OnLongClickListener<",
            "+",
            "Landroid/view/View;",
            ">;)TX;"
        }
    .end annotation

    const/16 v0, 0x10

    .line 986
    invoke-virtual {p0, v0}, Lcom/hjq/xtoast/XToast;->clearWindowFlags(I)Lcom/hjq/xtoast/XToast;

    const/4 v0, 0x1

    .line 988
    invoke-virtual {p1, v0}, Landroid/view/View;->setClickable(Z)V

    .line 989
    new-instance v0, Lcom/hjq/xtoast/ViewLongClickWrapper;

    invoke-direct {v0, p0, p2}, Lcom/hjq/xtoast/ViewLongClickWrapper;-><init>(Lcom/hjq/xtoast/XToast;Lcom/hjq/xtoast/XToast$OnLongClickListener;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-object p0
.end method

.method private setOnTouchListener(Landroid/view/View;Lcom/hjq/xtoast/XToast$OnTouchListener;)Lcom/hjq/xtoast/XToast;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Lcom/hjq/xtoast/XToast$OnTouchListener<",
            "+",
            "Landroid/view/View;",
            ">;)TX;"
        }
    .end annotation

    const/16 v0, 0x10

    .line 1006
    invoke-virtual {p0, v0}, Lcom/hjq/xtoast/XToast;->clearWindowFlags(I)Lcom/hjq/xtoast/XToast;

    const/4 v0, 0x1

    .line 1008
    invoke-virtual {p1, v0}, Landroid/view/View;->setEnabled(Z)V

    .line 1009
    new-instance v0, Lcom/hjq/xtoast/ViewTouchWrapper;

    invoke-direct {v0, p0, p2}, Lcom/hjq/xtoast/ViewTouchWrapper;-><init>(Lcom/hjq/xtoast/XToast;Lcom/hjq/xtoast/XToast$OnTouchListener;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-object p0
.end method


# virtual methods
.method public addWindowFlags(I)Lcom/hjq/xtoast/XToast;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TX;"
        }
    .end annotation

    .line 229
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    or-int/2addr p1, v1

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 230
    invoke-virtual {p0}, Lcom/hjq/xtoast/XToast;->update()V

    return-object p0
.end method

.method public cancel()V
    .locals 3

    .line 687
    iget-boolean v0, p0, Lcom/hjq/xtoast/XToast;->mShowing:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 694
    :try_start_0
    iget-object v1, p0, Lcom/hjq/xtoast/XToast;->mLifecycle:Lcom/hjq/xtoast/ActivityLifecycle;

    if-eqz v1, :cond_1

    .line 695
    invoke-virtual {v1}, Lcom/hjq/xtoast/ActivityLifecycle;->unregister()V

    .line 700
    :cond_1
    iget-object v1, p0, Lcom/hjq/xtoast/XToast;->mWindowManager:Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/hjq/xtoast/XToast;->mDecorView:Landroid/view/ViewGroup;

    invoke-interface {v1, v2}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V

    .line 703
    invoke-virtual {p0, p0}, Lcom/hjq/xtoast/XToast;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 706
    iget-object v1, p0, Lcom/hjq/xtoast/XToast;->mListener:Lcom/hjq/xtoast/XToast$OnLifecycle;

    if-eqz v1, :cond_2

    .line 707
    invoke-interface {v1, p0}, Lcom/hjq/xtoast/XToast$OnLifecycle;->onDismiss(Lcom/hjq/xtoast/XToast;)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v1

    goto :goto_2

    :catch_0
    move-exception v1

    goto :goto_0

    :catch_1
    move-exception v1

    goto :goto_0

    :catch_2
    move-exception v1

    .line 711
    :goto_0
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/RuntimeException;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 714
    :cond_2
    :goto_1
    iput-boolean v0, p0, Lcom/hjq/xtoast/XToast;->mShowing:Z

    return-void

    :goto_2
    iput-boolean v0, p0, Lcom/hjq/xtoast/XToast;->mShowing:Z

    .line 715
    throw v1
.end method

.method public clearWindowFlags(I)Lcom/hjq/xtoast/XToast;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TX;"
        }
    .end annotation

    .line 238
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    not-int p1, p1

    and-int/2addr p1, v1

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 239
    invoke-virtual {p0}, Lcom/hjq/xtoast/XToast;->update()V

    return-object p0
.end method

.method public findViewById(I)Landroid/view/View;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Landroid/view/View;",
            ">(I)TV;"
        }
    .end annotation

    .line 797
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mDecorView:Landroid/view/ViewGroup;

    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public getContentView()Landroid/view/View;
    .locals 2

    .line 787
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mDecorView:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 790
    :cond_0
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mDecorView:Landroid/view/ViewGroup;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    .line 773
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method public getDecorView()Landroid/view/View;
    .locals 1

    .line 780
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mDecorView:Landroid/view/ViewGroup;

    return-object v0
.end method

.method public getHandler()Landroid/os/Handler;
    .locals 1

    .line 914
    sget-object v0, Lcom/hjq/xtoast/XToast;->HANDLER:Landroid/os/Handler;

    return-object v0
.end method

.method public getWindowManager()Landroid/view/WindowManager;
    .locals 1

    .line 759
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowManager:Landroid/view/WindowManager;

    return-object v0
.end method

.method public getWindowParams()Landroid/view/WindowManager$LayoutParams;
    .locals 1

    .line 766
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    return-object v0
.end method

.method public hasWindowFlags(I)Z
    .locals 1

    .line 222
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/2addr p1, v0

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public isShowing()Z
    .locals 1

    .line 752
    iget-boolean v0, p0, Lcom/hjq/xtoast/XToast;->mShowing:Z

    return v0
.end method

.method public post(Ljava/lang/Runnable;)Z
    .locals 2

    const-wide/16 v0, 0x0

    .line 921
    invoke-virtual {p0, p1, v0, v1}, Lcom/hjq/xtoast/XToast;->postDelayed(Ljava/lang/Runnable;J)Z

    move-result p1

    return p1
.end method

.method public postAtTime(Ljava/lang/Runnable;J)Z
    .locals 1

    .line 939
    sget-object v0, Lcom/hjq/xtoast/XToast;->HANDLER:Landroid/os/Handler;

    invoke-virtual {v0, p1, p0, p2, p3}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;Ljava/lang/Object;J)Z

    move-result p1

    return p1
.end method

.method public postDelayed(Ljava/lang/Runnable;J)Z
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-gez v2, :cond_0

    move-wide p2, v0

    .line 931
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    add-long/2addr v0, p2

    invoke-virtual {p0, p1, v0, v1}, Lcom/hjq/xtoast/XToast;->postAtTime(Ljava/lang/Runnable;J)Z

    move-result p1

    return p1
.end method

.method public recycle()V
    .locals 1

    .line 733
    invoke-virtual {p0}, Lcom/hjq/xtoast/XToast;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 734
    invoke-virtual {p0}, Lcom/hjq/xtoast/XToast;->cancel()V

    .line 736
    :cond_0
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mListener:Lcom/hjq/xtoast/XToast$OnLifecycle;

    if-eqz v0, :cond_1

    .line 737
    invoke-interface {v0, p0}, Lcom/hjq/xtoast/XToast$OnLifecycle;->onRecycler(Lcom/hjq/xtoast/XToast;)V

    :cond_1
    const/4 v0, 0x0

    .line 739
    iput-object v0, p0, Lcom/hjq/xtoast/XToast;->mListener:Lcom/hjq/xtoast/XToast$OnLifecycle;

    .line 740
    iput-object v0, p0, Lcom/hjq/xtoast/XToast;->mContext:Landroid/content/Context;

    .line 741
    iput-object v0, p0, Lcom/hjq/xtoast/XToast;->mDecorView:Landroid/view/ViewGroup;

    .line 742
    iput-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowManager:Landroid/view/WindowManager;

    .line 743
    iput-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    .line 744
    iput-object v0, p0, Lcom/hjq/xtoast/XToast;->mLifecycle:Lcom/hjq/xtoast/ActivityLifecycle;

    .line 745
    iput-object v0, p0, Lcom/hjq/xtoast/XToast;->mDraggable:Lcom/hjq/xtoast/draggable/BaseDraggable;

    return-void
.end method

.method public removeCallbacks(Ljava/lang/Runnable;)V
    .locals 1

    .line 946
    sget-object v0, Lcom/hjq/xtoast/XToast;->HANDLER:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method public removeCallbacksAndMessages()V
    .locals 1

    .line 950
    sget-object v0, Lcom/hjq/xtoast/XToast;->HANDLER:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    return-void
.end method

.method public run()V
    .locals 0

    .line 1018
    invoke-virtual {p0}, Lcom/hjq/xtoast/XToast;->cancel()V

    return-void
.end method

.method public setAnimStyle(I)Lcom/hjq/xtoast/XToast;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TX;"
        }
    .end annotation

    .line 265
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I

    .line 266
    invoke-virtual {p0}, Lcom/hjq/xtoast/XToast;->update()V

    return-object p0
.end method

.method public setBackground(II)Lcom/hjq/xtoast/XToast;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)TX;"
        }
    .end annotation

    .line 876
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mContext:Landroid/content/Context;

    invoke-virtual {v0, p2}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    .line 880
    invoke-virtual {p0, p1, p2}, Lcom/hjq/xtoast/XToast;->setBackground(ILandroid/graphics/drawable/Drawable;)Lcom/hjq/xtoast/XToast;

    move-result-object p1

    return-object p1
.end method

.method public setBackground(ILandroid/graphics/drawable/Drawable;)Lcom/hjq/xtoast/XToast;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroid/graphics/drawable/Drawable;",
            ")TX;"
        }
    .end annotation

    .line 885
    invoke-virtual {p0, p1}, Lcom/hjq/xtoast/XToast;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object p0
.end method

.method public setBackgroundDimAmount(F)Lcom/hjq/xtoast/XToast;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(F)TX;"
        }
    .end annotation

    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-ltz v1, :cond_1

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v1, p1, v1

    if-gtz v1, :cond_1

    .line 207
    iget-object v1, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iput p1, v1, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    cmpl-float p1, p1, v0

    const/4 v0, 0x2

    if-eqz p1, :cond_0

    .line 210
    invoke-virtual {p0, v0}, Lcom/hjq/xtoast/XToast;->addWindowFlags(I)Lcom/hjq/xtoast/XToast;

    goto :goto_0

    .line 212
    :cond_0
    invoke-virtual {p0, v0}, Lcom/hjq/xtoast/XToast;->clearWindowFlags(I)Lcom/hjq/xtoast/XToast;

    .line 214
    :goto_0
    invoke-virtual {p0}, Lcom/hjq/xtoast/XToast;->update()V

    return-object p0

    .line 205
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "are you ok?"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setBitmapFormat(I)Lcom/hjq/xtoast/XToast;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TX;"
        }
    .end annotation

    .line 328
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->format:I

    .line 329
    invoke-virtual {p0}, Lcom/hjq/xtoast/XToast;->update()V

    return-object p0
.end method

.method public setBlurBehindRadius(I)Lcom/hjq/xtoast/XToast;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TX;"
        }
    .end annotation

    .line 426
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_0

    .line 427
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    invoke-virtual {v0, p1}, Landroid/view/WindowManager$LayoutParams;->setBlurBehindRadius(I)V

    const/4 p1, 0x4

    .line 428
    invoke-virtual {p0, p1}, Lcom/hjq/xtoast/XToast;->addWindowFlags(I)Lcom/hjq/xtoast/XToast;

    .line 429
    invoke-virtual {p0}, Lcom/hjq/xtoast/XToast;->update()V

    :cond_0
    return-object p0
.end method

.method public setButtonBrightness(F)Lcom/hjq/xtoast/XToast;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(F)TX;"
        }
    .end annotation

    .line 395
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->buttonBrightness:F

    .line 396
    invoke-virtual {p0}, Lcom/hjq/xtoast/XToast;->update()V

    return-object p0
.end method

.method public setColorMode(I)Lcom/hjq/xtoast/XToast;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TX;"
        }
    .end annotation

    .line 416
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    invoke-virtual {v0, p1}, Landroid/view/WindowManager$LayoutParams;->setColorMode(I)V

    .line 417
    invoke-virtual {p0}, Lcom/hjq/xtoast/XToast;->update()V

    return-object p0
.end method

.method public setContentView(I)Lcom/hjq/xtoast/XToast;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TX;"
        }
    .end annotation

    .line 499
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iget-object v1, p0, Lcom/hjq/xtoast/XToast;->mDecorView:Landroid/view/ViewGroup;

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/hjq/xtoast/XToast;->setContentView(Landroid/view/View;)Lcom/hjq/xtoast/XToast;

    move-result-object p1

    return-object p1
.end method

.method public setContentView(Landroid/view/View;)Lcom/hjq/xtoast/XToast;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")TX;"
        }
    .end annotation

    .line 503
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mDecorView:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-lez v0, :cond_0

    .line 504
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mDecorView:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 506
    :cond_0
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mDecorView:Landroid/view/ViewGroup;

    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 508
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    .line 509
    instance-of v0, p1, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v0, :cond_1

    .line 510
    move-object v0, p1

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    const/4 v1, 0x0

    .line 512
    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 513
    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 514
    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 515
    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 519
    :cond_1
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    if-nez v0, :cond_4

    .line 520
    instance-of v0, p1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    if-eqz v0, :cond_2

    .line 521
    move-object v0, p1

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    iget v0, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    if-eq v0, v1, :cond_3

    .line 523
    iget-object v1, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    goto :goto_0

    .line 525
    :cond_2
    instance-of v0, p1, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v0, :cond_3

    .line 526
    move-object v0, p1

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    iget v0, v0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    if-eq v0, v1, :cond_3

    .line 528
    iget-object v1, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 532
    :cond_3
    :goto_0
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    if-nez v0, :cond_4

    .line 534
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x11

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    :cond_4
    if-eqz p1, :cond_6

    .line 539
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    const/4 v1, -0x2

    if-ne v0, v1, :cond_5

    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    if-ne v0, v1, :cond_5

    .line 542
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iget v1, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 543
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iget p1, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    goto :goto_1

    .line 546
    :cond_5
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 547
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 551
    :cond_6
    :goto_1
    invoke-virtual {p0}, Lcom/hjq/xtoast/XToast;->update()V

    return-object p0
.end method

.method public setDecorView(Landroid/view/ViewGroup;)Lcom/hjq/xtoast/XToast;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/ViewGroup;",
            ")TX;"
        }
    .end annotation

    .line 491
    iput-object p1, p0, Lcom/hjq/xtoast/XToast;->mDecorView:Landroid/view/ViewGroup;

    return-object p0
.end method

.method public setDraggable()Lcom/hjq/xtoast/XToast;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TX;"
        }
    .end annotation

    .line 447
    new-instance v0, Lcom/hjq/xtoast/draggable/MovingDraggable;

    invoke-direct {v0}, Lcom/hjq/xtoast/draggable/MovingDraggable;-><init>()V

    invoke-virtual {p0, v0}, Lcom/hjq/xtoast/XToast;->setDraggable(Lcom/hjq/xtoast/draggable/BaseDraggable;)Lcom/hjq/xtoast/XToast;

    move-result-object v0

    return-object v0
.end method

.method public setDraggable(Lcom/hjq/xtoast/draggable/BaseDraggable;)Lcom/hjq/xtoast/XToast;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/hjq/xtoast/draggable/BaseDraggable;",
            ")TX;"
        }
    .end annotation

    const/16 v0, 0x10

    .line 455
    invoke-virtual {p0, v0}, Lcom/hjq/xtoast/XToast;->clearWindowFlags(I)Lcom/hjq/xtoast/XToast;

    const/16 v0, 0x200

    .line 457
    invoke-virtual {p0, v0}, Lcom/hjq/xtoast/XToast;->clearWindowFlags(I)Lcom/hjq/xtoast/XToast;

    .line 459
    iput-object p1, p0, Lcom/hjq/xtoast/XToast;->mDraggable:Lcom/hjq/xtoast/draggable/BaseDraggable;

    .line 460
    invoke-virtual {p0}, Lcom/hjq/xtoast/XToast;->isShowing()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 461
    invoke-virtual {p0}, Lcom/hjq/xtoast/XToast;->update()V

    .line 462
    iget-object p1, p0, Lcom/hjq/xtoast/XToast;->mDraggable:Lcom/hjq/xtoast/draggable/BaseDraggable;

    invoke-virtual {p1, p0}, Lcom/hjq/xtoast/draggable/BaseDraggable;->start(Lcom/hjq/xtoast/XToast;)V

    :cond_0
    return-object p0
.end method

.method public setDuration(I)Lcom/hjq/xtoast/XToast;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TX;"
        }
    .end annotation

    .line 471
    iput p1, p0, Lcom/hjq/xtoast/XToast;->mDuration:I

    .line 472
    invoke-virtual {p0}, Lcom/hjq/xtoast/XToast;->isShowing()Z

    move-result p1

    if-eqz p1, :cond_0

    iget p1, p0, Lcom/hjq/xtoast/XToast;->mDuration:I

    if-eqz p1, :cond_0

    .line 473
    invoke-virtual {p0, p0}, Lcom/hjq/xtoast/XToast;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 474
    iget p1, p0, Lcom/hjq/xtoast/XToast;->mDuration:I

    int-to-long v0, p1

    invoke-virtual {p0, p0, v0, v1}, Lcom/hjq/xtoast/XToast;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-object p0
.end method

.method public setGravity(I)Lcom/hjq/xtoast/XToast;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TX;"
        }
    .end annotation

    .line 149
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 150
    invoke-virtual {p0}, Lcom/hjq/xtoast/XToast;->update()V

    return-object p0
.end method

.method public setHeight(I)Lcom/hjq/xtoast/XToast;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TX;"
        }
    .end annotation

    .line 132
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 133
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mDecorView:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-lez v0, :cond_0

    .line 134
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mDecorView:Landroid/view/ViewGroup;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 135
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 136
    iget v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq v2, p1, :cond_0

    .line 137
    iput p1, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 138
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 141
    :cond_0
    invoke-virtual {p0}, Lcom/hjq/xtoast/XToast;->update()V

    return-object p0
.end method

.method public setHint(II)Lcom/hjq/xtoast/XToast;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)TX;"
        }
    .end annotation

    .line 855
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/hjq/xtoast/XToast;->setHint(ILjava/lang/CharSequence;)Lcom/hjq/xtoast/XToast;

    move-result-object p1

    return-object p1
.end method

.method public setHint(ILjava/lang/CharSequence;)Lcom/hjq/xtoast/XToast;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/CharSequence;",
            ")TX;"
        }
    .end annotation

    .line 858
    invoke-virtual {p0, p1}, Lcom/hjq/xtoast/XToast;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setHint(Ljava/lang/CharSequence;)V

    return-object p0
.end method

.method public setHintColor(II)Lcom/hjq/xtoast/XToast;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)TX;"
        }
    .end annotation

    .line 866
    invoke-virtual {p0, p1}, Lcom/hjq/xtoast/XToast;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setHintTextColor(I)V

    return-object p0
.end method

.method public setHorizontalMargin(F)Lcom/hjq/xtoast/XToast;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(F)TX;"
        }
    .end annotation

    .line 319
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->horizontalMargin:F

    .line 320
    invoke-virtual {p0}, Lcom/hjq/xtoast/XToast;->update()V

    return-object p0
.end method

.method public setImageDrawable(II)Lcom/hjq/xtoast/XToast;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)TX;"
        }
    .end annotation

    .line 898
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mContext:Landroid/content/Context;

    invoke-virtual {v0, p2}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    .line 902
    invoke-virtual {p0, p1, p2}, Lcom/hjq/xtoast/XToast;->setImageDrawable(ILandroid/graphics/drawable/Drawable;)Lcom/hjq/xtoast/XToast;

    move-result-object p1

    return-object p1
.end method

.method public setImageDrawable(ILandroid/graphics/drawable/Drawable;)Lcom/hjq/xtoast/XToast;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroid/graphics/drawable/Drawable;",
            ")TX;"
        }
    .end annotation

    .line 906
    invoke-virtual {p0, p1}, Lcom/hjq/xtoast/XToast;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-object p0
.end method

.method public setLayoutInDisplayCutoutMode(I)Lcom/hjq/xtoast/XToast;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TX;"
        }
    .end annotation

    .line 355
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_0

    .line 356
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 357
    invoke-virtual {p0}, Lcom/hjq/xtoast/XToast;->update()V

    :cond_0
    return-object p0
.end method

.method public setOnClickListener(ILcom/hjq/xtoast/XToast$OnClickListener;)Lcom/hjq/xtoast/XToast;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/hjq/xtoast/XToast$OnClickListener<",
            "+",
            "Landroid/view/View;",
            ">;)TX;"
        }
    .end annotation

    .line 961
    invoke-virtual {p0, p1}, Lcom/hjq/xtoast/XToast;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lcom/hjq/xtoast/XToast;->setOnClickListener(Landroid/view/View;Lcom/hjq/xtoast/XToast$OnClickListener;)Lcom/hjq/xtoast/XToast;

    move-result-object p1

    return-object p1
.end method

.method public setOnClickListener(Lcom/hjq/xtoast/XToast$OnClickListener;)Lcom/hjq/xtoast/XToast;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/hjq/xtoast/XToast$OnClickListener<",
            "+",
            "Landroid/view/View;",
            ">;)TX;"
        }
    .end annotation

    .line 957
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mDecorView:Landroid/view/ViewGroup;

    invoke-direct {p0, v0, p1}, Lcom/hjq/xtoast/XToast;->setOnClickListener(Landroid/view/View;Lcom/hjq/xtoast/XToast$OnClickListener;)Lcom/hjq/xtoast/XToast;

    move-result-object p1

    return-object p1
.end method

.method public setOnLongClickListener(ILcom/hjq/xtoast/XToast$OnLongClickListener;)Lcom/hjq/xtoast/XToast;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/hjq/xtoast/XToast$OnLongClickListener<",
            "+",
            "Landroid/view/View;",
            ">;)TX;"
        }
    .end annotation

    .line 981
    invoke-virtual {p0, p1}, Lcom/hjq/xtoast/XToast;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lcom/hjq/xtoast/XToast;->setOnLongClickListener(Landroid/view/View;Lcom/hjq/xtoast/XToast$OnLongClickListener;)Lcom/hjq/xtoast/XToast;

    move-result-object p1

    return-object p1
.end method

.method public setOnLongClickListener(Lcom/hjq/xtoast/XToast$OnLongClickListener;)Lcom/hjq/xtoast/XToast;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/hjq/xtoast/XToast$OnLongClickListener<",
            "+",
            "Landroid/view/View;",
            ">;)TX;"
        }
    .end annotation

    .line 977
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mDecorView:Landroid/view/ViewGroup;

    invoke-direct {p0, v0, p1}, Lcom/hjq/xtoast/XToast;->setOnLongClickListener(Landroid/view/View;Lcom/hjq/xtoast/XToast$OnLongClickListener;)Lcom/hjq/xtoast/XToast;

    move-result-object p1

    return-object p1
.end method

.method public setOnToastLifecycle(Lcom/hjq/xtoast/XToast$OnLifecycle;)Lcom/hjq/xtoast/XToast;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/hjq/xtoast/XToast$OnLifecycle;",
            ")TX;"
        }
    .end annotation

    .line 483
    iput-object p1, p0, Lcom/hjq/xtoast/XToast;->mListener:Lcom/hjq/xtoast/XToast$OnLifecycle;

    return-object p0
.end method

.method public setOnTouchListener(ILcom/hjq/xtoast/XToast$OnTouchListener;)Lcom/hjq/xtoast/XToast;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/hjq/xtoast/XToast$OnTouchListener<",
            "+",
            "Landroid/view/View;",
            ">;)TX;"
        }
    .end annotation

    .line 1001
    invoke-virtual {p0, p1}, Lcom/hjq/xtoast/XToast;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lcom/hjq/xtoast/XToast;->setOnTouchListener(Landroid/view/View;Lcom/hjq/xtoast/XToast$OnTouchListener;)Lcom/hjq/xtoast/XToast;

    move-result-object p1

    return-object p1
.end method

.method public setOnTouchListener(Lcom/hjq/xtoast/XToast$OnTouchListener;)Lcom/hjq/xtoast/XToast;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/hjq/xtoast/XToast$OnTouchListener<",
            "+",
            "Landroid/view/View;",
            ">;)TX;"
        }
    .end annotation

    .line 997
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mDecorView:Landroid/view/ViewGroup;

    invoke-direct {p0, v0, p1}, Lcom/hjq/xtoast/XToast;->setOnTouchListener(Landroid/view/View;Lcom/hjq/xtoast/XToast$OnTouchListener;)Lcom/hjq/xtoast/XToast;

    move-result-object p1

    return-object p1
.end method

.method public setOutsideTouchable(Z)Lcom/hjq/xtoast/XToast;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)TX;"
        }
    .end annotation

    const/16 v0, 0x28

    if-eqz p1, :cond_0

    .line 192
    invoke-virtual {p0, v0}, Lcom/hjq/xtoast/XToast;->addWindowFlags(I)Lcom/hjq/xtoast/XToast;

    goto :goto_0

    .line 194
    :cond_0
    invoke-virtual {p0, v0}, Lcom/hjq/xtoast/XToast;->clearWindowFlags(I)Lcom/hjq/xtoast/XToast;

    .line 196
    :goto_0
    invoke-virtual {p0}, Lcom/hjq/xtoast/XToast;->update()V

    return-object p0
.end method

.method public setPreferredDisplayModeId(I)Lcom/hjq/xtoast/XToast;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TX;"
        }
    .end annotation

    .line 367
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->preferredDisplayModeId:I

    .line 368
    invoke-virtual {p0}, Lcom/hjq/xtoast/XToast;->update()V

    return-object p0
.end method

.method public setPreferredRefreshRate(F)Lcom/hjq/xtoast/XToast;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(F)TX;"
        }
    .end annotation

    .line 405
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->preferredRefreshRate:F

    .line 406
    invoke-virtual {p0}, Lcom/hjq/xtoast/XToast;->update()V

    return-object p0
.end method

.method public setScreenBrightness(F)Lcom/hjq/xtoast/XToast;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(F)TX;"
        }
    .end annotation

    .line 386
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    .line 387
    invoke-virtual {p0}, Lcom/hjq/xtoast/XToast;->update()V

    return-object p0
.end method

.method public setScreenOrientation(I)Lcom/hjq/xtoast/XToast;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TX;"
        }
    .end annotation

    .line 162
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->screenOrientation:I

    .line 163
    invoke-virtual {p0}, Lcom/hjq/xtoast/XToast;->update()V

    return-object p0
.end method

.method public setSoftInputMode(I)Lcom/hjq/xtoast/XToast;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TX;"
        }
    .end annotation

    .line 281
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->softInputMode:I

    const/16 p1, 0x8

    .line 283
    invoke-virtual {p0, p1}, Lcom/hjq/xtoast/XToast;->clearWindowFlags(I)Lcom/hjq/xtoast/XToast;

    .line 284
    invoke-virtual {p0}, Lcom/hjq/xtoast/XToast;->update()V

    return-object p0
.end method

.method public setSystemUiVisibility(I)Lcom/hjq/xtoast/XToast;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TX;"
        }
    .end annotation

    .line 337
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->systemUiVisibility:I

    .line 338
    invoke-virtual {p0}, Lcom/hjq/xtoast/XToast;->update()V

    return-object p0
.end method

.method public setText(I)Lcom/hjq/xtoast/XToast;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TX;"
        }
    .end annotation

    const v0, 0x102000b

    .line 827
    invoke-virtual {p0, v0, p1}, Lcom/hjq/xtoast/XToast;->setText(II)Lcom/hjq/xtoast/XToast;

    move-result-object p1

    return-object p1
.end method

.method public setText(II)Lcom/hjq/xtoast/XToast;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)TX;"
        }
    .end annotation

    .line 831
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/hjq/xtoast/XToast;->setText(ILjava/lang/CharSequence;)Lcom/hjq/xtoast/XToast;

    move-result-object p1

    return-object p1
.end method

.method public setText(ILjava/lang/CharSequence;)Lcom/hjq/xtoast/XToast;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/CharSequence;",
            ")TX;"
        }
    .end annotation

    .line 839
    invoke-virtual {p0, p1}, Lcom/hjq/xtoast/XToast;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p0
.end method

.method public setText(Ljava/lang/CharSequence;)Lcom/hjq/xtoast/XToast;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/CharSequence;",
            ")TX;"
        }
    .end annotation

    const v0, 0x102000b

    .line 835
    invoke-virtual {p0, v0, p1}, Lcom/hjq/xtoast/XToast;->setText(ILjava/lang/CharSequence;)Lcom/hjq/xtoast/XToast;

    move-result-object p1

    return-object p1
.end method

.method public setTextColor(II)Lcom/hjq/xtoast/XToast;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)TX;"
        }
    .end annotation

    .line 847
    invoke-virtual {p0, p1}, Lcom/hjq/xtoast/XToast;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    return-object p0
.end method

.method public setVerticalMargin(F)Lcom/hjq/xtoast/XToast;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(F)TX;"
        }
    .end annotation

    .line 310
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->verticalMargin:F

    .line 311
    invoke-virtual {p0}, Lcom/hjq/xtoast/XToast;->update()V

    return-object p0
.end method

.method public setVerticalWeight(F)Lcom/hjq/xtoast/XToast;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(F)TX;"
        }
    .end annotation

    .line 346
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->verticalWeight:F

    .line 347
    invoke-virtual {p0}, Lcom/hjq/xtoast/XToast;->update()V

    return-object p0
.end method

.method public setVisibility(II)Lcom/hjq/xtoast/XToast;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)TX;"
        }
    .end annotation

    .line 819
    invoke-virtual {p0, p1}, Lcom/hjq/xtoast/XToast;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    return-object p0
.end method

.method public setWidth(I)Lcom/hjq/xtoast/XToast;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TX;"
        }
    .end annotation

    .line 115
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 116
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mDecorView:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-lez v0, :cond_0

    .line 117
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mDecorView:Landroid/view/ViewGroup;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 118
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 119
    iget v2, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-eq v2, p1, :cond_0

    .line 120
    iput p1, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 121
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 124
    :cond_0
    invoke-virtual {p0}, Lcom/hjq/xtoast/XToast;->update()V

    return-object p0
.end method

.method public setWindowAlpha(F)Lcom/hjq/xtoast/XToast;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(F)TX;"
        }
    .end annotation

    .line 301
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->alpha:F

    .line 302
    invoke-virtual {p0}, Lcom/hjq/xtoast/XToast;->update()V

    return-object p0
.end method

.method public setWindowFlags(I)Lcom/hjq/xtoast/XToast;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TX;"
        }
    .end annotation

    .line 247
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 248
    invoke-virtual {p0}, Lcom/hjq/xtoast/XToast;->update()V

    return-object p0
.end method

.method public setWindowParams(Landroid/view/WindowManager$LayoutParams;)Lcom/hjq/xtoast/XToast;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/WindowManager$LayoutParams;",
            ")TX;"
        }
    .end annotation

    .line 438
    iput-object p1, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    .line 439
    invoke-virtual {p0}, Lcom/hjq/xtoast/XToast;->update()V

    return-object p0
.end method

.method public setWindowTitle(Ljava/lang/CharSequence;)Lcom/hjq/xtoast/XToast;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/CharSequence;",
            ")TX;"
        }
    .end annotation

    .line 377
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    invoke-virtual {v0, p1}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    .line 378
    invoke-virtual {p0}, Lcom/hjq/xtoast/XToast;->update()V

    return-object p0
.end method

.method public setWindowToken(Landroid/os/IBinder;)Lcom/hjq/xtoast/XToast;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/IBinder;",
            ")TX;"
        }
    .end annotation

    .line 292
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iput-object p1, v0, Landroid/view/WindowManager$LayoutParams;->token:Landroid/os/IBinder;

    .line 293
    invoke-virtual {p0}, Lcom/hjq/xtoast/XToast;->update()V

    return-object p0
.end method

.method public setWindowType(I)Lcom/hjq/xtoast/XToast;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TX;"
        }
    .end annotation

    .line 256
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    .line 257
    invoke-virtual {p0}, Lcom/hjq/xtoast/XToast;->update()V

    return-object p0
.end method

.method public setXOffset(I)Lcom/hjq/xtoast/XToast;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TX;"
        }
    .end annotation

    .line 171
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 172
    invoke-virtual {p0}, Lcom/hjq/xtoast/XToast;->update()V

    return-object p0
.end method

.method public setYOffset(I)Lcom/hjq/xtoast/XToast;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TX;"
        }
    .end annotation

    .line 180
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 181
    invoke-virtual {p0}, Lcom/hjq/xtoast/XToast;->update()V

    return-object p0
.end method

.method public show()V
    .locals 3

    .line 629
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mDecorView:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    if-eqz v0, :cond_8

    .line 634
    iget-boolean v0, p0, Lcom/hjq/xtoast/XToast;->mShowing:Z

    if-eqz v0, :cond_0

    .line 635
    invoke-virtual {p0}, Lcom/hjq/xtoast/XToast;->update()V

    return-void

    .line 639
    :cond_0
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mContext:Landroid/content/Context;

    instance-of v1, v0, Landroid/app/Activity;

    if-eqz v1, :cond_2

    .line 640
    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mContext:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    .line 642
    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    return-void

    .line 649
    :cond_2
    :try_start_0
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mDecorView:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 650
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/hjq/xtoast/XToast;->mDecorView:Landroid/view/ViewGroup;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V

    .line 652
    :cond_3
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/hjq/xtoast/XToast;->mDecorView:Landroid/view/ViewGroup;

    iget-object v2, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x1

    .line 654
    iput-boolean v0, p0, Lcom/hjq/xtoast/XToast;->mShowing:Z

    .line 656
    iget v0, p0, Lcom/hjq/xtoast/XToast;->mDuration:I

    if-eqz v0, :cond_4

    .line 657
    invoke-virtual {p0, p0}, Lcom/hjq/xtoast/XToast;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 658
    iget v0, p0, Lcom/hjq/xtoast/XToast;->mDuration:I

    int-to-long v0, v0

    invoke-virtual {p0, p0, v0, v1}, Lcom/hjq/xtoast/XToast;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 661
    :cond_4
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mDraggable:Lcom/hjq/xtoast/draggable/BaseDraggable;

    if-eqz v0, :cond_5

    .line 662
    invoke-virtual {v0, p0}, Lcom/hjq/xtoast/draggable/BaseDraggable;->start(Lcom/hjq/xtoast/XToast;)V

    .line 666
    :cond_5
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mLifecycle:Lcom/hjq/xtoast/ActivityLifecycle;

    if-eqz v0, :cond_6

    .line 667
    invoke-virtual {v0}, Lcom/hjq/xtoast/ActivityLifecycle;->register()V

    .line 671
    :cond_6
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mListener:Lcom/hjq/xtoast/XToast$OnLifecycle;

    if-eqz v0, :cond_7

    .line 672
    invoke-interface {v0, p0}, Lcom/hjq/xtoast/XToast$OnLifecycle;->onShow(Lcom/hjq/xtoast/XToast;)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Landroid/view/WindowManager$BadTokenException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    goto :goto_0

    :catch_2
    move-exception v0

    goto :goto_0

    :catch_3
    move-exception v0

    .line 679
    :goto_0
    invoke-virtual {v0}, Ljava/lang/RuntimeException;->printStackTrace()V

    :cond_7
    :goto_1
    return-void

    .line 630
    :cond_8
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "WindowParams and view cannot be empty"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public showAsDropDown(Landroid/view/View;)V
    .locals 1

    const/16 v0, 0x50

    .line 556
    invoke-virtual {p0, p1, v0}, Lcom/hjq/xtoast/XToast;->showAsDropDown(Landroid/view/View;I)V

    return-void
.end method

.method public showAsDropDown(Landroid/view/View;I)V
    .locals 1

    const/4 v0, 0x0

    .line 560
    invoke-virtual {p0, p1, p2, v0, v0}, Lcom/hjq/xtoast/XToast;->showAsDropDown(Landroid/view/View;III)V

    return-void
.end method

.method public showAsDropDown(Landroid/view/View;III)V
    .locals 6

    .line 572
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mDecorView:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    if-eqz v0, :cond_8

    .line 579
    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Configuration;->getLayoutDirection()I

    move-result v0

    .line 578
    invoke-static {p2, v0}, Landroid/view/Gravity;->getAbsoluteGravity(II)I

    move-result p2

    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 583
    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 585
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 586
    invoke-virtual {p1, v1}, Landroid/view/View;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    .line 588
    iget-object v2, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    const v3, 0x800033

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 589
    iget-object v2, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    const/4 v3, 0x0

    aget v4, v0, v3

    iget v5, v1, Landroid/graphics/Rect;->left:I

    sub-int/2addr v4, v5

    add-int/2addr v4, p3

    iput v4, v2, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 590
    iget-object p3, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    const/4 v2, 0x1

    aget v0, v0, v2

    iget v1, v1, Landroid/graphics/Rect;->top:I

    sub-int/2addr v0, v1

    add-int/2addr v0, p4

    iput v0, p3, Landroid/view/WindowManager$LayoutParams;->y:I

    and-int/lit8 p3, p2, 0x3

    const/4 p4, 0x3

    if-ne p3, p4, :cond_2

    .line 593
    iget-object p3, p0, Lcom/hjq/xtoast/XToast;->mDecorView:Landroid/view/ViewGroup;

    invoke-virtual {p3}, Landroid/view/ViewGroup;->getWidth()I

    move-result p3

    if-nez p3, :cond_0

    .line 595
    iget-object p3, p0, Lcom/hjq/xtoast/XToast;->mDecorView:Landroid/view/ViewGroup;

    invoke-virtual {p3}, Landroid/view/ViewGroup;->getMeasuredWidth()I

    move-result p3

    :cond_0
    if-nez p3, :cond_1

    .line 598
    iget-object p3, p0, Lcom/hjq/xtoast/XToast;->mDecorView:Landroid/view/ViewGroup;

    invoke-static {v3, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p4

    .line 599
    invoke-static {v3, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    .line 598
    invoke-virtual {p3, p4, v0}, Landroid/view/ViewGroup;->measure(II)V

    .line 600
    iget-object p3, p0, Lcom/hjq/xtoast/XToast;->mDecorView:Landroid/view/ViewGroup;

    invoke-virtual {p3}, Landroid/view/ViewGroup;->getMeasuredWidth()I

    move-result p3

    .line 602
    :cond_1
    iget-object p4, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iget v0, p4, Landroid/view/WindowManager$LayoutParams;->x:I

    sub-int/2addr v0, p3

    iput v0, p4, Landroid/view/WindowManager$LayoutParams;->x:I

    goto :goto_0

    :cond_2
    and-int/lit8 p3, p2, 0x5

    const/4 p4, 0x5

    if-ne p3, p4, :cond_3

    .line 604
    iget-object p3, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iget p4, p3, Landroid/view/WindowManager$LayoutParams;->x:I

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    add-int/2addr p4, v0

    iput p4, p3, Landroid/view/WindowManager$LayoutParams;->x:I

    :cond_3
    :goto_0
    and-int/lit8 p3, p2, 0x30

    const/16 p4, 0x30

    if-ne p3, p4, :cond_6

    .line 608
    iget-object p1, p0, Lcom/hjq/xtoast/XToast;->mDecorView:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getHeight()I

    move-result p1

    if-nez p1, :cond_4

    .line 610
    iget-object p1, p0, Lcom/hjq/xtoast/XToast;->mDecorView:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getMeasuredHeight()I

    move-result p1

    :cond_4
    if-nez p1, :cond_5

    .line 613
    iget-object p1, p0, Lcom/hjq/xtoast/XToast;->mDecorView:Landroid/view/ViewGroup;

    invoke-static {v3, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    .line 614
    invoke-static {v3, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p3

    .line 613
    invoke-virtual {p1, p2, p3}, Landroid/view/ViewGroup;->measure(II)V

    .line 615
    iget-object p1, p0, Lcom/hjq/xtoast/XToast;->mDecorView:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getMeasuredHeight()I

    move-result p1

    .line 617
    :cond_5
    iget-object p2, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iget p3, p2, Landroid/view/WindowManager$LayoutParams;->y:I

    sub-int/2addr p3, p1

    iput p3, p2, Landroid/view/WindowManager$LayoutParams;->y:I

    goto :goto_1

    :cond_6
    const/16 p3, 0x50

    and-int/2addr p2, p3

    if-ne p2, p3, :cond_7

    .line 619
    iget-object p2, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    iget p3, p2, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    add-int/2addr p3, p1

    iput p3, p2, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 622
    :cond_7
    :goto_1
    invoke-virtual {p0}, Lcom/hjq/xtoast/XToast;->show()V

    return-void

    .line 573
    :cond_8
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "WindowParams and view cannot be empty"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public startActivity(Landroid/content/Intent;)V
    .locals 1

    .line 808
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mContext:Landroid/content/Context;

    instance-of v0, v0, Landroid/app/Activity;

    if-nez v0, :cond_0

    const/high16 v0, 0x10000000

    .line 810
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 812
    :cond_0
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mContext:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public startActivity(Ljava/lang/Class;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Activity;",
            ">;)V"
        }
    .end annotation

    .line 804
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/hjq/xtoast/XToast;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/hjq/xtoast/XToast;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public update()V
    .locals 3

    .line 722
    invoke-virtual {p0}, Lcom/hjq/xtoast/XToast;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 726
    :cond_0
    iget-object v0, p0, Lcom/hjq/xtoast/XToast;->mWindowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/hjq/xtoast/XToast;->mDecorView:Landroid/view/ViewGroup;

    iget-object v2, p0, Lcom/hjq/xtoast/XToast;->mWindowParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method
