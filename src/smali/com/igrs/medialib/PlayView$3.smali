.class Lcom/igrs/medialib/PlayView$3;
.super Ljava/lang/Object;
.source "PlayView.java"

# interfaces
.implements Landroid/view/SurfaceHolder$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/medialib/PlayView;->initView(ZZZLandroid/view/View$OnTouchListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/medialib/PlayView;


# direct methods
.method constructor <init>(Lcom/igrs/medialib/PlayView;)V
    .locals 0

    .line 186
    iput-object p1, p0, Lcom/igrs/medialib/PlayView$3;->this$0:Lcom/igrs/medialib/PlayView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .locals 1

    .line 198
    invoke-static {}, Lcom/igrs/medialib/PlayView;->access$400()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "-----surfaceChanged-> "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " x "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 199
    iget-object p1, p0, Lcom/igrs/medialib/PlayView$3;->this$0:Lcom/igrs/medialib/PlayView;

    invoke-static {p1}, Lcom/igrs/medialib/PlayView;->access$700(Lcom/igrs/medialib/PlayView;)Lcom/igrs/medialib/PlayView$ISizeChangedListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 200
    iget-object p1, p0, Lcom/igrs/medialib/PlayView$3;->this$0:Lcom/igrs/medialib/PlayView;

    invoke-static {p1}, Lcom/igrs/medialib/PlayView;->access$700(Lcom/igrs/medialib/PlayView;)Lcom/igrs/medialib/PlayView$ISizeChangedListener;

    move-result-object p1

    iget-object p2, p0, Lcom/igrs/medialib/PlayView$3;->this$0:Lcom/igrs/medialib/PlayView;

    invoke-static {p2}, Lcom/igrs/medialib/PlayView;->access$000(Lcom/igrs/medialib/PlayView;)Landroid/view/SurfaceView;

    move-result-object p2

    invoke-interface {p1, p2, p3, p4}, Lcom/igrs/medialib/PlayView$ISizeChangedListener;->onSurfaceSizeChanged(Landroid/view/View;II)V

    .line 201
    :cond_0
    iget-object p1, p0, Lcom/igrs/medialib/PlayView$3;->this$0:Lcom/igrs/medialib/PlayView;

    invoke-static {p1}, Lcom/igrs/medialib/PlayView;->access$800(Lcom/igrs/medialib/PlayView;)Lcom/igrs/medialib/BaseDecodecThread;

    return-void
.end method

.method public surfaceCreated(Landroid/view/SurfaceHolder;)V
    .locals 2

    .line 189
    invoke-static {}, Lcom/igrs/medialib/PlayView;->access$400()Ljava/lang/String;

    move-result-object v0

    const-string v1, "-----surfaceCreated->"

    invoke-static {v0, v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 191
    iget-object v0, p0, Lcom/igrs/medialib/PlayView$3;->this$0:Lcom/igrs/medialib/PlayView;

    invoke-static {v0}, Lcom/igrs/medialib/PlayView;->access$000(Lcom/igrs/medialib/PlayView;)Landroid/view/SurfaceView;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/SurfaceView;->setWillNotDraw(Z)V

    .line 193
    iget-object v0, p0, Lcom/igrs/medialib/PlayView$3;->this$0:Lcom/igrs/medialib/PlayView;

    invoke-interface {p1}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/igrs/medialib/PlayView;->access$600(Lcom/igrs/medialib/PlayView;Landroid/view/Surface;)V

    return-void
.end method

.method public surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .locals 0

    return-void
.end method
