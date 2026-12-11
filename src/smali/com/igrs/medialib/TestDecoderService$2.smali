.class Lcom/igrs/medialib/TestDecoderService$2;
.super Lcom/igrs/medialib/DecoderCallback;
.source "TestDecoderService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/medialib/TestDecoderService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private endoceCount:I

.field private tempHeight:I

.field private tempWidth:I

.field final synthetic this$0:Lcom/igrs/medialib/TestDecoderService;


# direct methods
.method constructor <init>(Lcom/igrs/medialib/TestDecoderService;)V
    .locals 0

    .line 151
    iput-object p1, p0, Lcom/igrs/medialib/TestDecoderService$2;->this$0:Lcom/igrs/medialib/TestDecoderService;

    invoke-direct {p0}, Lcom/igrs/medialib/DecoderCallback;-><init>()V

    const/4 p1, 0x0

    .line 152
    iput p1, p0, Lcom/igrs/medialib/TestDecoderService$2;->endoceCount:I

    return-void
.end method


# virtual methods
.method public decoderCallback(I)V
    .locals 2

    .line 158
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ScreenRecordService  decoderCallback->result:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    return-void
.end method

.method public decoderCallback(IFI)V
    .locals 0

    return-void
.end method

.method public decoderSizeChage(IILandroid/media/MediaFormat;)V
    .locals 1

    .line 169
    iget p3, p0, Lcom/igrs/medialib/TestDecoderService$2;->endoceCount:I

    add-int/lit8 p3, p3, 0x1

    iput p3, p0, Lcom/igrs/medialib/TestDecoderService$2;->endoceCount:I

    .line 170
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "ScreenRecordService  decoderSizeChage->"

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, "x"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, " endoceCount:"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    iget v0, p0, Lcom/igrs/medialib/TestDecoderService$2;->endoceCount:I

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 171
    iput p1, p0, Lcom/igrs/medialib/TestDecoderService$2;->tempWidth:I

    .line 172
    iput p2, p0, Lcom/igrs/medialib/TestDecoderService$2;->tempHeight:I

    .line 173
    div-int/lit8 p1, p1, 0x2

    .line 175
    iget-object p2, p0, Lcom/igrs/medialib/TestDecoderService$2;->this$0:Lcom/igrs/medialib/TestDecoderService;

    invoke-static {p2}, Lcom/igrs/medialib/TestDecoderService;->access$000(Lcom/igrs/medialib/TestDecoderService;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p2

    iput p1, p2, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 176
    iget-object p2, p0, Lcom/igrs/medialib/TestDecoderService$2;->this$0:Lcom/igrs/medialib/TestDecoderService;

    invoke-static {p2}, Lcom/igrs/medialib/TestDecoderService;->access$000(Lcom/igrs/medialib/TestDecoderService;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p2

    const/high16 p3, 0x3f800000    # 1.0f

    int-to-float p1, p1

    mul-float/2addr p1, p3

    iget p3, p0, Lcom/igrs/medialib/TestDecoderService$2;->tempHeight:I

    int-to-float p3, p3

    mul-float/2addr p1, p3

    iget p3, p0, Lcom/igrs/medialib/TestDecoderService$2;->tempWidth:I

    int-to-float p3, p3

    div-float/2addr p1, p3

    float-to-int p1, p1

    iput p1, p2, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 177
    iget-object p1, p0, Lcom/igrs/medialib/TestDecoderService$2;->this$0:Lcom/igrs/medialib/TestDecoderService;

    invoke-static {p1}, Lcom/igrs/medialib/TestDecoderService;->access$300(Lcom/igrs/medialib/TestDecoderService;)Landroid/os/Handler;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method

.method public requestKey()V
    .locals 0

    return-void
.end method
