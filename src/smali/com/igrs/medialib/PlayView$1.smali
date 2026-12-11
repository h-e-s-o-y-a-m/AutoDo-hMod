.class Lcom/igrs/medialib/PlayView$1;
.super Ljava/lang/Object;
.source "PlayView.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/medialib/PlayView;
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

    .line 75
    iput-object p1, p0, Lcom/igrs/medialib/PlayView$1;->this$0:Lcom/igrs/medialib/PlayView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 4

    .line 78
    iget-object p1, p0, Lcom/igrs/medialib/PlayView$1;->this$0:Lcom/igrs/medialib/PlayView;

    invoke-static {p1}, Lcom/igrs/medialib/PlayView;->access$000(Lcom/igrs/medialib/PlayView;)Landroid/view/SurfaceView;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/igrs/medialib/PlayView$1;->this$0:Lcom/igrs/medialib/PlayView;

    invoke-static {p1}, Lcom/igrs/medialib/PlayView;->access$100(Lcom/igrs/medialib/PlayView;)Landroid/view/TextureView;

    move-result-object p1

    if-nez p1, :cond_0

    return v0

    .line 82
    :cond_0
    :try_start_0
    iget-object p1, p0, Lcom/igrs/medialib/PlayView$1;->this$0:Lcom/igrs/medialib/PlayView;

    invoke-static {p1}, Lcom/igrs/medialib/PlayView;->access$200(Lcom/igrs/medialib/PlayView;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 83
    iget-object p1, p0, Lcom/igrs/medialib/PlayView$1;->this$0:Lcom/igrs/medialib/PlayView;

    invoke-static {p1}, Lcom/igrs/medialib/PlayView;->access$100(Lcom/igrs/medialib/PlayView;)Landroid/view/TextureView;

    move-result-object p1

    iget-object v1, p0, Lcom/igrs/medialib/PlayView$1;->this$0:Lcom/igrs/medialib/PlayView;

    invoke-static {v1}, Lcom/igrs/medialib/PlayView;->access$300(Lcom/igrs/medialib/PlayView;)Landroid/widget/RelativeLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/view/TextureView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    .line 85
    :cond_1
    iget-object p1, p0, Lcom/igrs/medialib/PlayView$1;->this$0:Lcom/igrs/medialib/PlayView;

    invoke-static {p1}, Lcom/igrs/medialib/PlayView;->access$000(Lcom/igrs/medialib/PlayView;)Landroid/view/SurfaceView;

    move-result-object p1

    iget-object v1, p0, Lcom/igrs/medialib/PlayView$1;->this$0:Lcom/igrs/medialib/PlayView;

    invoke-static {v1}, Lcom/igrs/medialib/PlayView;->access$300(Lcom/igrs/medialib/PlayView;)Landroid/widget/RelativeLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/view/SurfaceView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 88
    invoke-static {}, Lcom/igrs/medialib/PlayView;->access$400()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "handleMessage isShowTextureView "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/igrs/medialib/PlayView$1;->this$0:Lcom/igrs/medialib/PlayView;

    invoke-static {v3}, Lcom/igrs/medialib/PlayView;->access$200(Lcom/igrs/medialib/PlayView;)Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " e "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 89
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return v0
.end method
