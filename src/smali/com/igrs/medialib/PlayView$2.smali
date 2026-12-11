.class Lcom/igrs/medialib/PlayView$2;
.super Ljava/lang/Object;
.source "PlayView.java"

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;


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

    .line 134
    iput-object p1, p0, Lcom/igrs/medialib/PlayView$2;->this$0:Lcom/igrs/medialib/PlayView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .locals 0

    .line 137
    invoke-static {}, Lcom/igrs/medialib/PlayView;->access$400()Ljava/lang/String;

    move-result-object p2

    const-string p3, "ndk_qf-----onSurfaceTextureAvailable->"

    invoke-static {p2, p3}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 139
    :try_start_0
    iget-object p2, p0, Lcom/igrs/medialib/PlayView$2;->this$0:Lcom/igrs/medialib/PlayView;

    invoke-static {p2}, Lcom/igrs/medialib/PlayView;->access$500(Lcom/igrs/medialib/PlayView;)Landroid/graphics/SurfaceTexture;

    move-result-object p2

    if-nez p2, :cond_0

    .line 140
    iget-object p2, p0, Lcom/igrs/medialib/PlayView$2;->this$0:Lcom/igrs/medialib/PlayView;

    invoke-static {p2, p1}, Lcom/igrs/medialib/PlayView;->access$502(Lcom/igrs/medialib/PlayView;Landroid/graphics/SurfaceTexture;)Landroid/graphics/SurfaceTexture;

    .line 142
    iget-object p1, p0, Lcom/igrs/medialib/PlayView$2;->this$0:Lcom/igrs/medialib/PlayView;

    invoke-virtual {p1}, Lcom/igrs/medialib/PlayView;->getSurface()Landroid/view/Surface;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/igrs/medialib/PlayView;->access$600(Lcom/igrs/medialib/PlayView;Landroid/view/Surface;)V

    goto :goto_0

    .line 143
    :cond_0
    iget-object p1, p0, Lcom/igrs/medialib/PlayView$2;->this$0:Lcom/igrs/medialib/PlayView;

    invoke-static {p1}, Lcom/igrs/medialib/PlayView;->access$100(Lcom/igrs/medialib/PlayView;)Landroid/view/TextureView;

    move-result-object p1

    iget-object p2, p0, Lcom/igrs/medialib/PlayView$2;->this$0:Lcom/igrs/medialib/PlayView;

    invoke-static {p2}, Lcom/igrs/medialib/PlayView;->access$500(Lcom/igrs/medialib/PlayView;)Landroid/graphics/SurfaceTexture;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/view/TextureView;->setSurfaceTexture(Landroid/graphics/SurfaceTexture;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 147
    :catch_0
    :goto_0
    iget-object p1, p0, Lcom/igrs/medialib/PlayView$2;->this$0:Lcom/igrs/medialib/PlayView;

    invoke-static {p1}, Lcom/igrs/medialib/PlayView;->access$700(Lcom/igrs/medialib/PlayView;)Lcom/igrs/medialib/PlayView$ISizeChangedListener;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 148
    iget-object p1, p0, Lcom/igrs/medialib/PlayView$2;->this$0:Lcom/igrs/medialib/PlayView;

    invoke-static {p1}, Lcom/igrs/medialib/PlayView;->access$700(Lcom/igrs/medialib/PlayView;)Lcom/igrs/medialib/PlayView$ISizeChangedListener;

    move-result-object p1

    iget-object p2, p0, Lcom/igrs/medialib/PlayView$2;->this$0:Lcom/igrs/medialib/PlayView;

    invoke-virtual {p2}, Lcom/igrs/medialib/PlayView;->getSurface()Landroid/view/Surface;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/igrs/medialib/PlayView$ISizeChangedListener;->onSurfaceAvailable(Landroid/view/Surface;)V

    :cond_1
    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .locals 2

    .line 153
    invoke-static {}, Lcom/igrs/medialib/PlayView;->access$400()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "-----onSurfaceTextureSizeChanged-> "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " x "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 154
    iget-object p1, p0, Lcom/igrs/medialib/PlayView$2;->this$0:Lcom/igrs/medialib/PlayView;

    invoke-static {p1}, Lcom/igrs/medialib/PlayView;->access$700(Lcom/igrs/medialib/PlayView;)Lcom/igrs/medialib/PlayView$ISizeChangedListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 155
    iget-object p1, p0, Lcom/igrs/medialib/PlayView$2;->this$0:Lcom/igrs/medialib/PlayView;

    invoke-static {p1}, Lcom/igrs/medialib/PlayView;->access$700(Lcom/igrs/medialib/PlayView;)Lcom/igrs/medialib/PlayView$ISizeChangedListener;

    move-result-object p1

    iget-object v0, p0, Lcom/igrs/medialib/PlayView$2;->this$0:Lcom/igrs/medialib/PlayView;

    invoke-static {v0}, Lcom/igrs/medialib/PlayView;->access$100(Lcom/igrs/medialib/PlayView;)Landroid/view/TextureView;

    move-result-object v0

    invoke-interface {p1, v0, p2, p3}, Lcom/igrs/medialib/PlayView$ISizeChangedListener;->onSurfaceSizeChanged(Landroid/view/View;II)V

    .line 156
    :cond_0
    iget-object p1, p0, Lcom/igrs/medialib/PlayView$2;->this$0:Lcom/igrs/medialib/PlayView;

    invoke-static {p1}, Lcom/igrs/medialib/PlayView;->access$800(Lcom/igrs/medialib/PlayView;)Lcom/igrs/medialib/BaseDecodecThread;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 157
    iget-object p1, p0, Lcom/igrs/medialib/PlayView$2;->this$0:Lcom/igrs/medialib/PlayView;

    invoke-static {p1}, Lcom/igrs/medialib/PlayView;->access$800(Lcom/igrs/medialib/PlayView;)Lcom/igrs/medialib/BaseDecodecThread;

    move-result-object p1

    instance-of p1, p1, Lcom/igrs/medialib/DecodecThread;

    if-eqz p1, :cond_1

    .line 158
    iget-object p1, p0, Lcom/igrs/medialib/PlayView$2;->this$0:Lcom/igrs/medialib/PlayView;

    invoke-static {p1}, Lcom/igrs/medialib/PlayView;->access$800(Lcom/igrs/medialib/PlayView;)Lcom/igrs/medialib/BaseDecodecThread;

    move-result-object p1

    check-cast p1, Lcom/igrs/medialib/DecodecThread;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/igrs/medialib/DecodecThread;->setIsChangeSize(Z)V

    :cond_1
    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .locals 0

    return-void
.end method
