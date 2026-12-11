.class public Lcom/igrs/mp4/PcmRecord;
.super Ljava/lang/Object;
.source "PcmRecord.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/igrs/mp4/PcmRecord$Callback;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "PcmRecord"


# instance fields
.field private audioRecord:Landroid/media/AudioRecord;

.field private bufferSize:I

.field private volatile loop:Z

.field private mCallback:Lcom/igrs/mp4/PcmRecord$Callback;

.field private workThread:Ljava/lang/Thread;


# direct methods
.method public constructor <init>()V
    .locals 7

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 14
    iput-boolean v0, p0, Lcom/igrs/mp4/PcmRecord;->loop:Z

    const/16 v0, 0x10

    const/4 v1, 0x2

    const/16 v2, 0x3e80

    .line 19
    invoke-static {v2, v0, v1}, Landroid/media/AudioRecord;->getMinBufferSize(III)I

    move-result v0

    iput v0, p0, Lcom/igrs/mp4/PcmRecord;->bufferSize:I

    .line 20
    new-instance v0, Landroid/media/AudioRecord;

    const/4 v2, 0x1

    const/16 v3, 0x3e80

    const/16 v4, 0x10

    const/4 v5, 0x2

    iget v6, p0, Lcom/igrs/mp4/PcmRecord;->bufferSize:I

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Landroid/media/AudioRecord;-><init>(IIIII)V

    iput-object v0, p0, Lcom/igrs/mp4/PcmRecord;->audioRecord:Landroid/media/AudioRecord;

    return-void
.end method

.method static synthetic access$000(Lcom/igrs/mp4/PcmRecord;)Landroid/media/AudioRecord;
    .locals 0

    .line 7
    iget-object p0, p0, Lcom/igrs/mp4/PcmRecord;->audioRecord:Landroid/media/AudioRecord;

    return-object p0
.end method

.method static synthetic access$100(Lcom/igrs/mp4/PcmRecord;)I
    .locals 0

    .line 7
    iget p0, p0, Lcom/igrs/mp4/PcmRecord;->bufferSize:I

    return p0
.end method

.method static synthetic access$200(Lcom/igrs/mp4/PcmRecord;)Z
    .locals 0

    .line 7
    iget-boolean p0, p0, Lcom/igrs/mp4/PcmRecord;->loop:Z

    return p0
.end method

.method static synthetic access$300(Lcom/igrs/mp4/PcmRecord;)Lcom/igrs/mp4/PcmRecord$Callback;
    .locals 0

    .line 7
    iget-object p0, p0, Lcom/igrs/mp4/PcmRecord;->mCallback:Lcom/igrs/mp4/PcmRecord$Callback;

    return-object p0
.end method


# virtual methods
.method public release()V
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/igrs/mp4/PcmRecord;->audioRecord:Landroid/media/AudioRecord;

    if-eqz v0, :cond_0

    .line 66
    invoke-virtual {v0}, Landroid/media/AudioRecord;->release()V

    :cond_0
    const/4 v0, 0x0

    .line 67
    iput-object v0, p0, Lcom/igrs/mp4/PcmRecord;->audioRecord:Landroid/media/AudioRecord;

    return-void
.end method

.method public setCallback(Lcom/igrs/mp4/PcmRecord$Callback;)V
    .locals 0

    .line 71
    iput-object p1, p0, Lcom/igrs/mp4/PcmRecord;->mCallback:Lcom/igrs/mp4/PcmRecord$Callback;

    return-void
.end method

.method public startRecord()V
    .locals 1

    .line 28
    iget-boolean v0, p0, Lcom/igrs/mp4/PcmRecord;->loop:Z

    if-eqz v0, :cond_0

    return-void

    .line 30
    :cond_0
    new-instance v0, Lcom/igrs/mp4/PcmRecord$1;

    invoke-direct {v0, p0}, Lcom/igrs/mp4/PcmRecord$1;-><init>(Lcom/igrs/mp4/PcmRecord;)V

    iput-object v0, p0, Lcom/igrs/mp4/PcmRecord;->workThread:Ljava/lang/Thread;

    const/4 v0, 0x1

    .line 51
    iput-boolean v0, p0, Lcom/igrs/mp4/PcmRecord;->loop:Z

    .line 52
    iget-object v0, p0, Lcom/igrs/mp4/PcmRecord;->workThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public stopRecord()V
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/igrs/mp4/PcmRecord;->audioRecord:Landroid/media/AudioRecord;

    if-eqz v0, :cond_0

    .line 58
    invoke-virtual {v0}, Landroid/media/AudioRecord;->stop()V

    :cond_0
    const/4 v0, 0x0

    .line 59
    iput-boolean v0, p0, Lcom/igrs/mp4/PcmRecord;->loop:Z

    .line 60
    iget-object v0, p0, Lcom/igrs/mp4/PcmRecord;->workThread:Ljava/lang/Thread;

    if-eqz v0, :cond_1

    .line 61
    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    :cond_1
    return-void
.end method
