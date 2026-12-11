.class public Lcom/igrs/medialib/jni/NativeCodec;
.super Ljava/lang/Thread;
.source "NativeCodec.java"


# instance fields
.field private decoderCallback:Lcom/igrs/medialib/DecoderCallback;

.field private isExit:Z

.field private surface:Landroid/view/Surface;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "opusLib"

    .line 14
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Landroid/view/Surface;Lcom/igrs/medialib/DecoderCallback;)V
    .locals 1

    .line 41
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    const-string v0, "ndk_qf->NativeCodec"

    .line 42
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 43
    iput-object p2, p0, Lcom/igrs/medialib/jni/NativeCodec;->decoderCallback:Lcom/igrs/medialib/DecoderCallback;

    .line 44
    iput-object p1, p0, Lcom/igrs/medialib/jni/NativeCodec;->surface:Landroid/view/Surface;

    return-void
.end method

.method private native init(Landroid/view/Surface;II)Z
.end method

.method private native putData([BJI)V
.end method

.method private native setPlaying(Z)V
.end method

.method private size_change_callback(II)V
    .locals 2

    .line 29
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ndk_qf desk_size_change_callback: ---------  new_w:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "  new_h:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 30
    iget-object v0, p0, Lcom/igrs/medialib/jni/NativeCodec;->decoderCallback:Lcom/igrs/medialib/DecoderCallback;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 31
    invoke-virtual {v0, p1, p2, v1}, Lcom/igrs/medialib/DecoderCallback;->decoderSizeChage(IILandroid/media/MediaFormat;)V

    :cond_0
    return-void
.end method

.method private native uninit()V
.end method


# virtual methods
.method public onDestroy()V
    .locals 1

    const/4 v0, 0x1

    .line 80
    iput-boolean v0, p0, Lcom/igrs/medialib/jni/NativeCodec;->isExit:Z

    .line 81
    invoke-direct {p0}, Lcom/igrs/medialib/jni/NativeCodec;->uninit()V

    .line 83
    :try_start_0
    invoke-virtual {p0}, Lcom/igrs/medialib/jni/NativeCodec;->interrupt()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public run()V
    .locals 4

    .line 51
    invoke-super {p0}, Ljava/lang/Thread;->run()V

    const/4 v0, -0x8

    .line 52
    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    .line 53
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ndk_qf->run:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/igrs/medialib/jni/NativeCodec;->isExit:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 54
    iget-object v0, p0, Lcom/igrs/medialib/jni/NativeCodec;->surface:Landroid/view/Surface;

    const/16 v1, 0x780

    const/16 v2, 0x438

    invoke-direct {p0, v0, v1, v2}, Lcom/igrs/medialib/jni/NativeCodec;->init(Landroid/view/Surface;II)Z

    move-result v0

    .line 55
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ndk_qf->id:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    if-nez v0, :cond_1

    .line 57
    iget-object v0, p0, Lcom/igrs/medialib/jni/NativeCodec;->decoderCallback:Lcom/igrs/medialib/DecoderCallback;

    if-eqz v0, :cond_0

    const/4 v1, 0x3

    .line 58
    invoke-virtual {v0, v1}, Lcom/igrs/medialib/DecoderCallback;->decoderCallback(I)V

    :cond_0
    return-void

    .line 62
    :cond_1
    iget-object v0, p0, Lcom/igrs/medialib/jni/NativeCodec;->decoderCallback:Lcom/igrs/medialib/DecoderCallback;

    if-eqz v0, :cond_2

    const/4 v1, 0x0

    .line 63
    invoke-virtual {v0, v1}, Lcom/igrs/medialib/DecoderCallback;->decoderCallback(I)V

    .line 66
    :cond_2
    :goto_0
    iget-boolean v0, p0, Lcom/igrs/medialib/jni/NativeCodec;->isExit:Z

    if-nez v0, :cond_3

    .line 70
    :try_start_0
    invoke-static {}, Lcom/igrs/medialib/VideoManage;->getInstance()Lcom/igrs/medialib/VideoManage;

    move-result-object v0

    iget-object v0, v0, Lcom/igrs/medialib/VideoManage;->dataQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->take()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 72
    array-length v1, v0

    const-wide/16 v2, 0x0

    invoke-direct {p0, v0, v2, v3, v1}, Lcom/igrs/medialib/jni/NativeCodec;->putData([BJI)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 74
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ndk_qf->run: e "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    return-void
.end method
