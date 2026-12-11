.class public interface abstract Lcom/igrs/medialib/PlayView$ISizeChangedListener;
.super Ljava/lang/Object;
.source "PlayView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/medialib/PlayView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "ISizeChangedListener"
.end annotation


# virtual methods
.method public abstract onSurfaceAvailable(Landroid/view/Surface;)V
.end method

.method public abstract onSurfaceDestroyed()V
.end method

.method public abstract onSurfaceSizeChanged(Landroid/view/View;II)V
.end method

.method public abstract onVideoSizeChanged(II)V
.end method
