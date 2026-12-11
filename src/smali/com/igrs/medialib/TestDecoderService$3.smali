.class Lcom/igrs/medialib/TestDecoderService$3;
.super Ljava/lang/Object;
.source "TestDecoderService.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/medialib/TestDecoderService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/medialib/TestDecoderService;


# direct methods
.method constructor <init>(Lcom/igrs/medialib/TestDecoderService;)V
    .locals 0

    .line 187
    iput-object p1, p0, Lcom/igrs/medialib/TestDecoderService$3;->this$0:Lcom/igrs/medialib/TestDecoderService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 2

    .line 190
    iget-object p1, p0, Lcom/igrs/medialib/TestDecoderService$3;->this$0:Lcom/igrs/medialib/TestDecoderService;

    invoke-static {p1}, Lcom/igrs/medialib/TestDecoderService;->access$200(Lcom/igrs/medialib/TestDecoderService;)Landroid/view/WindowManager;

    move-result-object p1

    iget-object v0, p0, Lcom/igrs/medialib/TestDecoderService$3;->this$0:Lcom/igrs/medialib/TestDecoderService;

    invoke-static {v0}, Lcom/igrs/medialib/TestDecoderService;->access$100(Lcom/igrs/medialib/TestDecoderService;)Landroid/view/TextureView;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/medialib/TestDecoderService$3;->this$0:Lcom/igrs/medialib/TestDecoderService;

    invoke-static {v1}, Lcom/igrs/medialib/TestDecoderService;->access$000(Lcom/igrs/medialib/TestDecoderService;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p1, 0x0

    return p1
.end method
