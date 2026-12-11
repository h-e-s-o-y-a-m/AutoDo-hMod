.class Lcom/igrs/mp4/PcmRecord$1;
.super Ljava/lang/Thread;
.source "PcmRecord.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/mp4/PcmRecord;->startRecord()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/mp4/PcmRecord;


# direct methods
.method constructor <init>(Lcom/igrs/mp4/PcmRecord;)V
    .locals 0

    .line 30
    iput-object p1, p0, Lcom/igrs/mp4/PcmRecord$1;->this$0:Lcom/igrs/mp4/PcmRecord;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 33
    iget-object v0, p0, Lcom/igrs/mp4/PcmRecord$1;->this$0:Lcom/igrs/mp4/PcmRecord;

    invoke-static {v0}, Lcom/igrs/mp4/PcmRecord;->access$000(Lcom/igrs/mp4/PcmRecord;)Landroid/media/AudioRecord;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 34
    iget-object v0, p0, Lcom/igrs/mp4/PcmRecord$1;->this$0:Lcom/igrs/mp4/PcmRecord;

    invoke-static {v0}, Lcom/igrs/mp4/PcmRecord;->access$000(Lcom/igrs/mp4/PcmRecord;)Landroid/media/AudioRecord;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/AudioRecord;->startRecording()V

    .line 36
    :cond_0
    iget-object v0, p0, Lcom/igrs/mp4/PcmRecord$1;->this$0:Lcom/igrs/mp4/PcmRecord;

    invoke-static {v0}, Lcom/igrs/mp4/PcmRecord;->access$100(Lcom/igrs/mp4/PcmRecord;)I

    move-result v0

    new-array v0, v0, [B

    .line 37
    :cond_1
    :goto_0
    iget-object v1, p0, Lcom/igrs/mp4/PcmRecord$1;->this$0:Lcom/igrs/mp4/PcmRecord;

    invoke-static {v1}, Lcom/igrs/mp4/PcmRecord;->access$200(Lcom/igrs/mp4/PcmRecord;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v1

    if-nez v1, :cond_2

    .line 39
    iget-object v1, p0, Lcom/igrs/mp4/PcmRecord$1;->this$0:Lcom/igrs/mp4/PcmRecord;

    invoke-static {v1}, Lcom/igrs/mp4/PcmRecord;->access$000(Lcom/igrs/mp4/PcmRecord;)Landroid/media/AudioRecord;

    move-result-object v1

    iget-object v2, p0, Lcom/igrs/mp4/PcmRecord$1;->this$0:Lcom/igrs/mp4/PcmRecord;

    invoke-static {v2}, Lcom/igrs/mp4/PcmRecord;->access$100(Lcom/igrs/mp4/PcmRecord;)I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v3, v2}, Landroid/media/AudioRecord;->read([BII)I

    move-result v1

    if-lez v1, :cond_1

    .line 42
    iget-object v1, p0, Lcom/igrs/mp4/PcmRecord$1;->this$0:Lcom/igrs/mp4/PcmRecord;

    invoke-static {v1}, Lcom/igrs/mp4/PcmRecord;->access$300(Lcom/igrs/mp4/PcmRecord;)Lcom/igrs/mp4/PcmRecord$Callback;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 43
    iget-object v1, p0, Lcom/igrs/mp4/PcmRecord$1;->this$0:Lcom/igrs/mp4/PcmRecord;

    invoke-static {v1}, Lcom/igrs/mp4/PcmRecord;->access$300(Lcom/igrs/mp4/PcmRecord;)Lcom/igrs/mp4/PcmRecord$Callback;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/igrs/mp4/PcmRecord$Callback;->audioData([B)V

    goto :goto_0

    :cond_2
    return-void
.end method
