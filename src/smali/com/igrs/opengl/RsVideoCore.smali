.class public Lcom/igrs/opengl/RsVideoCore;
.super Ljava/util/Observable;
.source "RsVideoCore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/igrs/opengl/RsVideoCore$OnFrameAvailableListener;
    }
.end annotation


# static fields
.field private static instance:Lcom/igrs/opengl/RsVideoCore;


# instance fields
.field private mBuffer:Ljava/nio/ByteBuffer;

.field private final mEGLHelper:Lcom/igrs/opengl/util/EglCore;

.field public mHeight:I

.field private mShowFilter:Lcom/igrs/opengl/filter/AFilter;

.field private mSurfaceTexture:Landroid/graphics/SurfaceTexture;

.field private mSurfaceTextureId:I

.field private mThreadOwner:Ljava/lang/String;

.field public mWidth:I

.field private mediaPlayer:Landroid/media/MediaPlayer;

.field private video_size:Landroid/util/Size;


# direct methods
.method private constructor <init>()V
    .locals 3

    .line 49
    invoke-direct {p0}, Ljava/util/Observable;-><init>()V

    const/16 v0, 0x1e0

    .line 24
    iput v0, p0, Lcom/igrs/opengl/RsVideoCore;->mWidth:I

    const/16 v0, 0x280

    .line 25
    iput v0, p0, Lcom/igrs/opengl/RsVideoCore;->mHeight:I

    .line 27
    new-instance v0, Landroid/util/Size;

    const/4 v1, 0x1

    invoke-direct {v0, v1, v1}, Landroid/util/Size;-><init>(II)V

    iput-object v0, p0, Lcom/igrs/opengl/RsVideoCore;->video_size:Landroid/util/Size;

    .line 133
    iget v0, p0, Lcom/igrs/opengl/RsVideoCore;->mWidth:I

    iget v1, p0, Lcom/igrs/opengl/RsVideoCore;->mHeight:I

    mul-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x4

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lcom/igrs/opengl/RsVideoCore;->mBuffer:Ljava/nio/ByteBuffer;

    .line 51
    new-instance v0, Lcom/igrs/opengl/util/EglCore;

    const/16 v1, 0x360

    const/16 v2, 0x780

    invoke-direct {v0, v1, v2}, Lcom/igrs/opengl/util/EglCore;-><init>(II)V

    iput-object v0, p0, Lcom/igrs/opengl/RsVideoCore;->mEGLHelper:Lcom/igrs/opengl/util/EglCore;

    .line 53
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/igrs/opengl/RsVideoCore;->setThreadOwner(Ljava/lang/String;)V

    .line 68
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RsVideoCore()-------video_size:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/igrs/opengl/RsVideoCore;->video_size:Landroid/util/Size;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " hashCode:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$000(Lcom/igrs/opengl/RsVideoCore;)Landroid/graphics/SurfaceTexture;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/igrs/opengl/RsVideoCore;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;

    return-object p0
.end method

.method static synthetic access$100(Lcom/igrs/opengl/RsVideoCore;Ljava/lang/Object;)V
    .locals 0

    .line 22
    invoke-direct {p0, p1}, Lcom/igrs/opengl/RsVideoCore;->postMessage(Ljava/lang/Object;)V

    return-void
.end method

.method public static getInstance()Lcom/igrs/opengl/RsVideoCore;
    .locals 2

    .line 39
    sget-object v0, Lcom/igrs/opengl/RsVideoCore;->instance:Lcom/igrs/opengl/RsVideoCore;

    if-nez v0, :cond_1

    .line 40
    const-class v0, Lcom/igrs/opengl/RsVideoCore;

    monitor-enter v0

    .line 41
    :try_start_0
    sget-object v1, Lcom/igrs/opengl/RsVideoCore;->instance:Lcom/igrs/opengl/RsVideoCore;

    if-nez v1, :cond_0

    .line 42
    new-instance v1, Lcom/igrs/opengl/RsVideoCore;

    invoke-direct {v1}, Lcom/igrs/opengl/RsVideoCore;-><init>()V

    sput-object v1, Lcom/igrs/opengl/RsVideoCore;->instance:Lcom/igrs/opengl/RsVideoCore;

    .line 44
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 46
    :cond_1
    :goto_0
    sget-object v0, Lcom/igrs/opengl/RsVideoCore;->instance:Lcom/igrs/opengl/RsVideoCore;

    return-object v0
.end method

.method private postMessage(Ljava/lang/Object;)V
    .locals 0

    .line 169
    invoke-virtual {p0}, Lcom/igrs/opengl/RsVideoCore;->setChanged()V

    .line 170
    invoke-virtual {p0, p1}, Lcom/igrs/opengl/RsVideoCore;->notifyObservers(Ljava/lang/Object;)V

    return-void
.end method

.method private setThreadOwner(Ljava/lang/String;)V
    .locals 2

    .line 136
    iput-object p1, p0, Lcom/igrs/opengl/RsVideoCore;->mThreadOwner:Ljava/lang/String;

    const-string p1, "RsVideoCore setThreadOwner--------1"

    .line 137
    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 138
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/igrs/opengl/RsVideoCore;->mThreadOwner:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    const-string p1, "RsVideoCore setRenderer: This thread does not own the OpenGL context."

    .line 139
    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    return-void

    .line 142
    :cond_0
    invoke-static {}, Lcom/igrs/opengl/util/GlesUtil;->createCameraTexture()I

    move-result p1

    iput p1, p0, Lcom/igrs/opengl/RsVideoCore;->mSurfaceTextureId:I

    .line 143
    new-instance p1, Lcom/igrs/opengl/filter/OesFilter;

    invoke-direct {p1}, Lcom/igrs/opengl/filter/OesFilter;-><init>()V

    iput-object p1, p0, Lcom/igrs/opengl/RsVideoCore;->mShowFilter:Lcom/igrs/opengl/filter/AFilter;

    .line 144
    invoke-virtual {p1}, Lcom/igrs/opengl/filter/AFilter;->create()V

    .line 145
    iget-object p1, p0, Lcom/igrs/opengl/RsVideoCore;->mShowFilter:Lcom/igrs/opengl/filter/AFilter;

    iget v0, p0, Lcom/igrs/opengl/RsVideoCore;->mSurfaceTextureId:I

    invoke-virtual {p1, v0}, Lcom/igrs/opengl/filter/AFilter;->setTextureId(I)V

    .line 146
    iget-object p1, p0, Lcom/igrs/opengl/RsVideoCore;->mShowFilter:Lcom/igrs/opengl/filter/AFilter;

    invoke-virtual {p1}, Lcom/igrs/opengl/filter/AFilter;->getMatrix()[F

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Lcom/igrs/opengl/util/MatrixUtils;->flip([FZZ)[F

    .line 148
    new-instance p1, Landroid/graphics/SurfaceTexture;

    iget v0, p0, Lcom/igrs/opengl/RsVideoCore;->mSurfaceTextureId:I

    invoke-direct {p1, v0}, Landroid/graphics/SurfaceTexture;-><init>(I)V

    iput-object p1, p0, Lcom/igrs/opengl/RsVideoCore;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;

    .line 149
    new-instance v0, Lcom/igrs/opengl/RsVideoCore$1;

    invoke-direct {v0, p0}, Lcom/igrs/opengl/RsVideoCore$1;-><init>(Lcom/igrs/opengl/RsVideoCore;)V

    invoke-virtual {p1, v0}, Landroid/graphics/SurfaceTexture;->setOnFrameAvailableListener(Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;)V

    const-string p1, "RsVideoCore setThreadOwner--------2"

    .line 165
    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getTextureId()I
    .locals 1

    .line 174
    iget v0, p0, Lcom/igrs/opengl/RsVideoCore;->mSurfaceTextureId:I

    return v0
.end method

.method public onDestroy()V
    .locals 2

    .line 194
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RsVideoCore onDestroy-------video_size:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/igrs/opengl/RsVideoCore;->video_size:Landroid/util/Size;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " hashCode:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 199
    iget-object v0, p0, Lcom/igrs/opengl/RsVideoCore;->mediaPlayer:Landroid/media/MediaPlayer;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 200
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V

    .line 201
    iput-object v1, p0, Lcom/igrs/opengl/RsVideoCore;->mediaPlayer:Landroid/media/MediaPlayer;

    .line 203
    :cond_0
    iget-object v0, p0, Lcom/igrs/opengl/RsVideoCore;->mEGLHelper:Lcom/igrs/opengl/util/EglCore;

    if-eqz v0, :cond_1

    .line 204
    invoke-virtual {v0}, Lcom/igrs/opengl/util/EglCore;->destroy()V

    .line 206
    :cond_1
    const-class v0, Lcom/igrs/opengl/RsVideoCore;

    monitor-enter v0

    .line 207
    :try_start_0
    sput-object v1, Lcom/igrs/opengl/RsVideoCore;->instance:Lcom/igrs/opengl/RsVideoCore;

    .line 208
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public setDataSource(Ljava/util/concurrent/LinkedBlockingQueue;II)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/LinkedBlockingQueue<",
            "[B>;II)V"
        }
    .end annotation

    .line 73
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "RsVideoCore setDataSource-------"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "x"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 113
    :try_start_0
    new-instance p1, Landroid/media/MediaPlayer;

    invoke-direct {p1}, Landroid/media/MediaPlayer;-><init>()V

    iput-object p1, p0, Lcom/igrs/opengl/RsVideoCore;->mediaPlayer:Landroid/media/MediaPlayer;

    const/4 p2, 0x3

    .line 114
    invoke-virtual {p1, p2}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    .line 122
    iget-object p1, p0, Lcom/igrs/opengl/RsVideoCore;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->prepare()V

    .line 123
    iget-object p1, p0, Lcom/igrs/opengl/RsVideoCore;->mediaPlayer:Landroid/media/MediaPlayer;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/media/MediaPlayer;->setLooping(Z)V

    .line 125
    iget-object p1, p0, Lcom/igrs/opengl/RsVideoCore;->mediaPlayer:Landroid/media/MediaPlayer;

    new-instance p2, Landroid/view/Surface;

    iget-object p3, p0, Lcom/igrs/opengl/RsVideoCore;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;

    invoke-direct {p2, p3}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    invoke-virtual {p1, p2}, Landroid/media/MediaPlayer;->setSurface(Landroid/view/Surface;)V

    .line 126
    iget-object p1, p0, Lcom/igrs/opengl/RsVideoCore;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 129
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public updataSize(II)V
    .locals 0

    return-void
.end method
