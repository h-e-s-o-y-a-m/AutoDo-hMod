.class public Lcom/igrs/mp4/AACRecord;
.super Ljava/lang/Object;
.source "AACRecord.java"


# instance fields
.field private aacEncoder:Lcom/igrs/mp4/AACEncoder;

.field private pcmRecord:Lcom/igrs/mp4/PcmRecord;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    new-instance v0, Lcom/igrs/mp4/PcmRecord;

    invoke-direct {v0}, Lcom/igrs/mp4/PcmRecord;-><init>()V

    iput-object v0, p0, Lcom/igrs/mp4/AACRecord;->pcmRecord:Lcom/igrs/mp4/PcmRecord;

    .line 7
    new-instance v0, Lcom/igrs/mp4/AACEncoder;

    invoke-direct {v0}, Lcom/igrs/mp4/AACEncoder;-><init>()V

    iput-object v0, p0, Lcom/igrs/mp4/AACRecord;->aacEncoder:Lcom/igrs/mp4/AACEncoder;

    .line 10
    iget-object v0, p0, Lcom/igrs/mp4/AACRecord;->pcmRecord:Lcom/igrs/mp4/PcmRecord;

    new-instance v1, Lcom/igrs/mp4/AACRecord$1;

    invoke-direct {v1, p0}, Lcom/igrs/mp4/AACRecord$1;-><init>(Lcom/igrs/mp4/AACRecord;)V

    invoke-virtual {v0, v1}, Lcom/igrs/mp4/PcmRecord;->setCallback(Lcom/igrs/mp4/PcmRecord$Callback;)V

    return-void
.end method

.method static synthetic access$000(Lcom/igrs/mp4/AACRecord;)Lcom/igrs/mp4/AACEncoder;
    .locals 0

    .line 3
    iget-object p0, p0, Lcom/igrs/mp4/AACRecord;->aacEncoder:Lcom/igrs/mp4/AACEncoder;

    return-object p0
.end method


# virtual methods
.method public setAudioEnCoderListener(Lcom/igrs/mp4/AudioEnCoderListener;)V
    .locals 1

    .line 20
    iget-object v0, p0, Lcom/igrs/mp4/AACRecord;->aacEncoder:Lcom/igrs/mp4/AACEncoder;

    invoke-virtual {v0, p1}, Lcom/igrs/mp4/AACEncoder;->setAudioEnCoderListener(Lcom/igrs/mp4/AudioEnCoderListener;)V

    return-void
.end method

.method public start()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 24
    iget-object v0, p0, Lcom/igrs/mp4/AACRecord;->pcmRecord:Lcom/igrs/mp4/PcmRecord;

    invoke-virtual {v0}, Lcom/igrs/mp4/PcmRecord;->startRecord()V

    .line 25
    iget-object v0, p0, Lcom/igrs/mp4/AACRecord;->aacEncoder:Lcom/igrs/mp4/AACEncoder;

    invoke-virtual {v0}, Lcom/igrs/mp4/AACEncoder;->start()V

    return-void
.end method

.method public stop()V
    .locals 2

    .line 32
    iget-object v0, p0, Lcom/igrs/mp4/AACRecord;->pcmRecord:Lcom/igrs/mp4/PcmRecord;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 33
    invoke-virtual {v0}, Lcom/igrs/mp4/PcmRecord;->stopRecord()V

    .line 34
    iput-object v1, p0, Lcom/igrs/mp4/AACRecord;->pcmRecord:Lcom/igrs/mp4/PcmRecord;

    .line 36
    :cond_0
    iget-object v0, p0, Lcom/igrs/mp4/AACRecord;->aacEncoder:Lcom/igrs/mp4/AACEncoder;

    if-eqz v0, :cond_1

    .line 37
    invoke-virtual {v0}, Lcom/igrs/mp4/AACEncoder;->stop()V

    .line 38
    iput-object v1, p0, Lcom/igrs/mp4/AACRecord;->aacEncoder:Lcom/igrs/mp4/AACEncoder;

    :cond_1
    return-void
.end method
