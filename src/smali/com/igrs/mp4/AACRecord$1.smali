.class Lcom/igrs/mp4/AACRecord$1;
.super Ljava/lang/Object;
.source "AACRecord.java"

# interfaces
.implements Lcom/igrs/mp4/PcmRecord$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/mp4/AACRecord;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/mp4/AACRecord;


# direct methods
.method constructor <init>(Lcom/igrs/mp4/AACRecord;)V
    .locals 0

    .line 10
    iput-object p1, p0, Lcom/igrs/mp4/AACRecord$1;->this$0:Lcom/igrs/mp4/AACRecord;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public audioData([B)V
    .locals 1

    .line 13
    iget-object v0, p0, Lcom/igrs/mp4/AACRecord$1;->this$0:Lcom/igrs/mp4/AACRecord;

    invoke-static {v0}, Lcom/igrs/mp4/AACRecord;->access$000(Lcom/igrs/mp4/AACRecord;)Lcom/igrs/mp4/AACEncoder;

    move-result-object v0

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    .line 14
    iget-object v0, p0, Lcom/igrs/mp4/AACRecord$1;->this$0:Lcom/igrs/mp4/AACRecord;

    invoke-static {v0}, Lcom/igrs/mp4/AACRecord;->access$000(Lcom/igrs/mp4/AACRecord;)Lcom/igrs/mp4/AACEncoder;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/igrs/mp4/AACEncoder;->putPcm([B)V

    :cond_0
    return-void
.end method
