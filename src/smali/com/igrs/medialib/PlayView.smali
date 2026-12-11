.class public Lcom/igrs/medialib/PlayView;
.super Landroid/widget/RelativeLayout;
.source "PlayView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/igrs/medialib/PlayView$ISizeChangedListener;
    }
.end annotation


# static fields
.field private static TAG:Ljava/lang/String; = "playView"


# instance fields
.field private context:Landroid/content/Context;

.field private decodecThread:Lcom/igrs/medialib/BaseDecodecThread;

.field private decoderCallback:Lcom/igrs/medialib/DecoderCallback;

.field private isAdb:Z

.field private isH264:Z

.field private isShowTextureView:Z

.field private l_height:I

.field private l_width:I

.field private layoutParams:Landroid/widget/RelativeLayout$LayoutParams;

.field private mPlayViewSurface:Landroid/view/SurfaceView;

.field private mPlayViewTexture:Landroid/view/TextureView;

.field private mSurfaceHolder:Landroid/view/SurfaceHolder;

.field mainParams:Landroid/view/ViewGroup$LayoutParams;

.field private sizeChangedListener:Lcom/igrs/medialib/PlayView$ISizeChangedListener;

.field private surfaceTexture:Landroid/graphics/SurfaceTexture;

.field private final uiHandler:Landroid/os/Handler;

.field private video_height:I

.field private video_width:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 47
    invoke-direct {p0, p1, v0}, Lcom/igrs/medialib/PlayView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 51
    invoke-direct {p0, p1, p2, v0}, Lcom/igrs/medialib/PlayView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 55
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x0

    .line 34
    iput p2, p0, Lcom/igrs/medialib/PlayView;->l_width:I

    .line 35
    iput p2, p0, Lcom/igrs/medialib/PlayView;->l_height:I

    const/4 p3, 0x1

    .line 36
    iput p3, p0, Lcom/igrs/medialib/PlayView;->video_width:I

    .line 37
    iput p3, p0, Lcom/igrs/medialib/PlayView;->video_height:I

    .line 38
    iput-boolean p2, p0, Lcom/igrs/medialib/PlayView;->isShowTextureView:Z

    .line 39
    iput-boolean p2, p0, Lcom/igrs/medialib/PlayView;->isAdb:Z

    .line 40
    iput-boolean p3, p0, Lcom/igrs/medialib/PlayView;->isH264:Z

    .line 42
    new-instance p2, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {p2, p3, p3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    iput-object p2, p0, Lcom/igrs/medialib/PlayView;->layoutParams:Landroid/widget/RelativeLayout$LayoutParams;

    .line 75
    new-instance p2, Landroid/os/Handler;

    new-instance p3, Lcom/igrs/medialib/PlayView$1;

    invoke-direct {p3, p0}, Lcom/igrs/medialib/PlayView$1;-><init>(Lcom/igrs/medialib/PlayView;)V

    invoke-direct {p2, p3}, Landroid/os/Handler;-><init>(Landroid/os/Handler$Callback;)V

    iput-object p2, p0, Lcom/igrs/medialib/PlayView;->uiHandler:Landroid/os/Handler;

    .line 227
    new-instance p2, Lcom/igrs/medialib/PlayView$4;

    invoke-direct {p2, p0}, Lcom/igrs/medialib/PlayView$4;-><init>(Lcom/igrs/medialib/PlayView;)V

    iput-object p2, p0, Lcom/igrs/medialib/PlayView;->decoderCallback:Lcom/igrs/medialib/DecoderCallback;

    .line 56
    iput-object p1, p0, Lcom/igrs/medialib/PlayView;->context:Landroid/content/Context;

    return-void
.end method

.method static synthetic access$000(Lcom/igrs/medialib/PlayView;)Landroid/view/SurfaceView;
    .locals 0

    .line 26
    iget-object p0, p0, Lcom/igrs/medialib/PlayView;->mPlayViewSurface:Landroid/view/SurfaceView;

    return-object p0
.end method

.method static synthetic access$100(Lcom/igrs/medialib/PlayView;)Landroid/view/TextureView;
    .locals 0

    .line 26
    iget-object p0, p0, Lcom/igrs/medialib/PlayView;->mPlayViewTexture:Landroid/view/TextureView;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/igrs/medialib/PlayView;)I
    .locals 0

    .line 26
    iget p0, p0, Lcom/igrs/medialib/PlayView;->l_height:I

    return p0
.end method

.method static synthetic access$1102(Lcom/igrs/medialib/PlayView;I)I
    .locals 0

    .line 26
    iput p1, p0, Lcom/igrs/medialib/PlayView;->video_width:I

    return p1
.end method

.method static synthetic access$1202(Lcom/igrs/medialib/PlayView;I)I
    .locals 0

    .line 26
    iput p1, p0, Lcom/igrs/medialib/PlayView;->video_height:I

    return p1
.end method

.method static synthetic access$200(Lcom/igrs/medialib/PlayView;)Z
    .locals 0

    .line 26
    iget-boolean p0, p0, Lcom/igrs/medialib/PlayView;->isShowTextureView:Z

    return p0
.end method

.method static synthetic access$300(Lcom/igrs/medialib/PlayView;)Landroid/widget/RelativeLayout$LayoutParams;
    .locals 0

    .line 26
    iget-object p0, p0, Lcom/igrs/medialib/PlayView;->layoutParams:Landroid/widget/RelativeLayout$LayoutParams;

    return-object p0
.end method

.method static synthetic access$400()Ljava/lang/String;
    .locals 1

    .line 26
    sget-object v0, Lcom/igrs/medialib/PlayView;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$500(Lcom/igrs/medialib/PlayView;)Landroid/graphics/SurfaceTexture;
    .locals 0

    .line 26
    iget-object p0, p0, Lcom/igrs/medialib/PlayView;->surfaceTexture:Landroid/graphics/SurfaceTexture;

    return-object p0
.end method

.method static synthetic access$502(Lcom/igrs/medialib/PlayView;Landroid/graphics/SurfaceTexture;)Landroid/graphics/SurfaceTexture;
    .locals 0

    .line 26
    iput-object p1, p0, Lcom/igrs/medialib/PlayView;->surfaceTexture:Landroid/graphics/SurfaceTexture;

    return-object p1
.end method

.method static synthetic access$600(Lcom/igrs/medialib/PlayView;Landroid/view/Surface;)V
    .locals 0

    .line 26
    invoke-direct {p0, p1}, Lcom/igrs/medialib/PlayView;->initDecoder(Landroid/view/Surface;)V

    return-void
.end method

.method static synthetic access$700(Lcom/igrs/medialib/PlayView;)Lcom/igrs/medialib/PlayView$ISizeChangedListener;
    .locals 0

    .line 26
    iget-object p0, p0, Lcom/igrs/medialib/PlayView;->sizeChangedListener:Lcom/igrs/medialib/PlayView$ISizeChangedListener;

    return-object p0
.end method

.method static synthetic access$800(Lcom/igrs/medialib/PlayView;)Lcom/igrs/medialib/BaseDecodecThread;
    .locals 0

    .line 26
    iget-object p0, p0, Lcom/igrs/medialib/PlayView;->decodecThread:Lcom/igrs/medialib/BaseDecodecThread;

    return-object p0
.end method

.method static synthetic access$900(Lcom/igrs/medialib/PlayView;)I
    .locals 0

    .line 26
    iget p0, p0, Lcom/igrs/medialib/PlayView;->l_width:I

    return p0
.end method

.method private initDecoder(Landroid/view/Surface;)V
    .locals 3

    .line 259
    sget-object v0, Lcom/igrs/medialib/PlayView;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "initDecoder isAdb:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, p0, Lcom/igrs/medialib/PlayView;->isAdb:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " isH264:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/igrs/medialib/PlayView;->isH264:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 265
    new-instance v0, Lcom/igrs/medialib/DecodecThread_car;

    iget-boolean v1, p0, Lcom/igrs/medialib/PlayView;->isH264:Z

    if-eqz v1, :cond_0

    const-string v1, "video/avc"

    goto :goto_0

    :cond_0
    const-string v1, "video/hevc"

    :goto_0
    iget-object v2, p0, Lcom/igrs/medialib/PlayView;->decoderCallback:Lcom/igrs/medialib/DecoderCallback;

    invoke-direct {v0, p1, v1, v2}, Lcom/igrs/medialib/DecodecThread_car;-><init>(Landroid/view/Surface;Ljava/lang/String;Lcom/igrs/medialib/DecoderCallback;)V

    iput-object v0, p0, Lcom/igrs/medialib/PlayView;->decodecThread:Lcom/igrs/medialib/BaseDecodecThread;

    .line 267
    invoke-virtual {v0}, Lcom/igrs/medialib/BaseDecodecThread;->start()V

    return-void
.end method


# virtual methods
.method public getSurface()Landroid/view/Surface;
    .locals 2

    .line 272
    new-instance v0, Landroid/view/Surface;

    iget-object v1, p0, Lcom/igrs/medialib/PlayView;->surfaceTexture:Landroid/graphics/SurfaceTexture;

    invoke-direct {v0, v1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    return-object v0
.end method

.method public initView(ZZZLandroid/view/View$OnTouchListener;)V
    .locals 3

    .line 121
    sget-object v0, Lcom/igrs/medialib/PlayView;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ndk_qf-----initView->isShowTextureView:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " isH264:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 122
    iput-boolean p3, p0, Lcom/igrs/medialib/PlayView;->isH264:Z

    .line 123
    iput-boolean p2, p0, Lcom/igrs/medialib/PlayView;->isAdb:Z

    .line 124
    iput-boolean p1, p0, Lcom/igrs/medialib/PlayView;->isShowTextureView:Z

    .line 125
    invoke-virtual {p0}, Lcom/igrs/medialib/PlayView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    iput-object p2, p0, Lcom/igrs/medialib/PlayView;->mainParams:Landroid/view/ViewGroup$LayoutParams;

    .line 127
    invoke-virtual {p0}, Lcom/igrs/medialib/PlayView;->releaseView()V

    const/4 p2, 0x0

    const/16 p3, 0x11

    if-eqz p1, :cond_1

    .line 129
    new-instance p1, Landroid/view/TextureView;

    iget-object v0, p0, Lcom/igrs/medialib/PlayView;->context:Landroid/content/Context;

    invoke-direct {p1, v0}, Landroid/view/TextureView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/igrs/medialib/PlayView;->mPlayViewTexture:Landroid/view/TextureView;

    .line 130
    invoke-virtual {p0, p3}, Lcom/igrs/medialib/PlayView;->setGravity(I)V

    .line 131
    iget-object p1, p0, Lcom/igrs/medialib/PlayView;->mPlayViewTexture:Landroid/view/TextureView;

    invoke-virtual {p0, p1, p2}, Lcom/igrs/medialib/PlayView;->addView(Landroid/view/View;I)V

    .line 132
    iget-object p1, p0, Lcom/igrs/medialib/PlayView;->mPlayViewTexture:Landroid/view/TextureView;

    iget-object p2, p0, Lcom/igrs/medialib/PlayView;->layoutParams:Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {p1, p2}, Landroid/view/TextureView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz p4, :cond_0

    .line 133
    iget-object p1, p0, Lcom/igrs/medialib/PlayView;->mPlayViewTexture:Landroid/view/TextureView;

    invoke-virtual {p1, p4}, Landroid/view/TextureView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 134
    :cond_0
    iget-object p1, p0, Lcom/igrs/medialib/PlayView;->mPlayViewTexture:Landroid/view/TextureView;

    new-instance p2, Lcom/igrs/medialib/PlayView$2;

    invoke-direct {p2, p0}, Lcom/igrs/medialib/PlayView$2;-><init>(Lcom/igrs/medialib/PlayView;)V

    invoke-virtual {p1, p2}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    goto :goto_0

    .line 175
    :cond_1
    new-instance p1, Landroid/view/SurfaceView;

    iget-object v0, p0, Lcom/igrs/medialib/PlayView;->context:Landroid/content/Context;

    invoke-direct {p1, v0}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/igrs/medialib/PlayView;->mPlayViewSurface:Landroid/view/SurfaceView;

    .line 176
    invoke-virtual {p0, p3}, Lcom/igrs/medialib/PlayView;->setGravity(I)V

    .line 177
    iget-object p1, p0, Lcom/igrs/medialib/PlayView;->mPlayViewSurface:Landroid/view/SurfaceView;

    invoke-virtual {p0, p1, p2}, Lcom/igrs/medialib/PlayView;->addView(Landroid/view/View;I)V

    .line 178
    iget-object p1, p0, Lcom/igrs/medialib/PlayView;->mPlayViewSurface:Landroid/view/SurfaceView;

    iget-object p2, p0, Lcom/igrs/medialib/PlayView;->layoutParams:Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {p1, p2}, Landroid/view/SurfaceView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz p4, :cond_2

    .line 179
    iget-object p1, p0, Lcom/igrs/medialib/PlayView;->mPlayViewSurface:Landroid/view/SurfaceView;

    invoke-virtual {p1, p4}, Landroid/view/SurfaceView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 180
    :cond_2
    iget-object p1, p0, Lcom/igrs/medialib/PlayView;->mPlayViewSurface:Landroid/view/SurfaceView;

    invoke-virtual {p1}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object p1

    iput-object p1, p0, Lcom/igrs/medialib/PlayView;->mSurfaceHolder:Landroid/view/SurfaceHolder;

    .line 183
    iget-object p1, p0, Lcom/igrs/medialib/PlayView;->mPlayViewSurface:Landroid/view/SurfaceView;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/view/SurfaceView;->setWillNotDraw(Z)V

    .line 186
    iget-object p1, p0, Lcom/igrs/medialib/PlayView;->mSurfaceHolder:Landroid/view/SurfaceHolder;

    new-instance p2, Lcom/igrs/medialib/PlayView$3;

    invoke-direct {p2, p0}, Lcom/igrs/medialib/PlayView$3;-><init>(Lcom/igrs/medialib/PlayView;)V

    invoke-interface {p1, p2}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    :goto_0
    return-void
.end method

.method public isAvailable()Z
    .locals 2

    .line 64
    iget-object v0, p0, Lcom/igrs/medialib/PlayView;->mPlayViewSurface:Landroid/view/SurfaceView;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/igrs/medialib/PlayView;->mPlayViewTexture:Landroid/view/TextureView;

    if-nez v0, :cond_0

    return v1

    .line 68
    :cond_0
    iget-object v0, p0, Lcom/igrs/medialib/PlayView;->mPlayViewTexture:Landroid/view/TextureView;

    if-eqz v0, :cond_1

    .line 69
    invoke-virtual {v0}, Landroid/view/TextureView;->isAvailable()Z

    move-result v0

    return v0

    :cond_1
    return v1
.end method

.method public onDestroy()V
    .locals 2

    .line 314
    sget-object v0, Lcom/igrs/medialib/PlayView;->TAG:Ljava/lang/String;

    const-string v1, "onDestroy"

    invoke-static {v0, v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 315
    iget-object v0, p0, Lcom/igrs/medialib/PlayView;->decodecThread:Lcom/igrs/medialib/BaseDecodecThread;

    if-eqz v0, :cond_0

    .line 316
    invoke-virtual {v0}, Lcom/igrs/medialib/BaseDecodecThread;->onDestroy()V

    const/4 v0, 0x0

    .line 317
    iput-object v0, p0, Lcom/igrs/medialib/PlayView;->decodecThread:Lcom/igrs/medialib/BaseDecodecThread;

    :cond_0
    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 277
    invoke-super/range {p0 .. p5}, Landroid/widget/RelativeLayout;->onLayout(ZIIII)V

    .line 278
    iget p1, p0, Lcom/igrs/medialib/PlayView;->l_width:I

    const-string p2, " x "

    if-ne p1, p4, :cond_1

    iget p1, p0, Lcom/igrs/medialib/PlayView;->l_height:I

    if-eq p1, p5, :cond_0

    goto :goto_0

    .line 284
    :cond_0
    sget-object p1, Lcom/igrs/medialib/PlayView;->TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "2-----onLayout->view size:"

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p4, p0, Lcom/igrs/medialib/PlayView;->l_width:I

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget p3, p0, Lcom/igrs/medialib/PlayView;->l_height:I

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 279
    :cond_1
    :goto_0
    iput p4, p0, Lcom/igrs/medialib/PlayView;->l_width:I

    .line 280
    iput p5, p0, Lcom/igrs/medialib/PlayView;->l_height:I

    .line 281
    sget-object p1, Lcom/igrs/medialib/PlayView;->TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "1-----onLayout->view size:"

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p4, p0, Lcom/igrs/medialib/PlayView;->l_width:I

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget p3, p0, Lcom/igrs/medialib/PlayView;->l_height:I

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 282
    invoke-virtual {p0}, Lcom/igrs/medialib/PlayView;->resetSurfaceSize()V

    :goto_1
    return-void
.end method

.method protected onMeasure(II)V
    .locals 1

    .line 97
    invoke-super {p0, p1, p2}, Landroid/widget/RelativeLayout;->onMeasure(II)V

    .line 98
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    iput p1, p0, Lcom/igrs/medialib/PlayView;->l_width:I

    .line 99
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    iput p1, p0, Lcom/igrs/medialib/PlayView;->l_height:I

    .line 100
    sget-object p1, Lcom/igrs/medialib/PlayView;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "-----onMeasure->"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lcom/igrs/medialib/PlayView;->l_width:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " x "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget v0, p0, Lcom/igrs/medialib/PlayView;->l_height:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public declared-synchronized releaseView()V
    .locals 2

    monitor-enter p0

    .line 216
    :try_start_0
    sget-object v0, Lcom/igrs/medialib/PlayView;->TAG:Ljava/lang/String;

    const-string v1, "releaseView"

    invoke-static {v0, v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 217
    iget-object v0, p0, Lcom/igrs/medialib/PlayView;->decodecThread:Lcom/igrs/medialib/BaseDecodecThread;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 218
    invoke-virtual {v0}, Lcom/igrs/medialib/BaseDecodecThread;->onDestroy()V

    .line 219
    iput-object v1, p0, Lcom/igrs/medialib/PlayView;->decodecThread:Lcom/igrs/medialib/BaseDecodecThread;

    .line 221
    :cond_0
    iput-object v1, p0, Lcom/igrs/medialib/PlayView;->surfaceTexture:Landroid/graphics/SurfaceTexture;

    .line 222
    invoke-virtual {p0}, Lcom/igrs/medialib/PlayView;->getChildCount()I

    move-result v0

    if-lez v0, :cond_1

    .line 223
    invoke-virtual {p0}, Lcom/igrs/medialib/PlayView;->removeAllViews()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 225
    :cond_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public resetSurfaceSize()V
    .locals 6

    .line 289
    iget-object v0, p0, Lcom/igrs/medialib/PlayView;->uiHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 292
    iget v0, p0, Lcom/igrs/medialib/PlayView;->video_width:I

    iget v1, p0, Lcom/igrs/medialib/PlayView;->video_height:I

    const/high16 v2, 0x3f800000    # 1.0f

    if-le v0, v1, :cond_0

    .line 293
    iget v3, p0, Lcom/igrs/medialib/PlayView;->l_width:I

    int-to-float v4, v3

    mul-float/2addr v4, v2

    int-to-float v5, v1

    mul-float/2addr v4, v5

    int-to-float v5, v0

    div-float/2addr v4, v5

    float-to-int v4, v4

    .line 295
    iget v5, p0, Lcom/igrs/medialib/PlayView;->l_height:I

    if-le v4, v5, :cond_1

    int-to-float v3, v5

    mul-float/2addr v3, v2

    int-to-float v0, v0

    mul-float/2addr v3, v0

    int-to-float v0, v1

    div-float/2addr v3, v0

    float-to-int v3, v3

    move v4, v5

    goto :goto_0

    .line 300
    :cond_0
    iget v4, p0, Lcom/igrs/medialib/PlayView;->l_height:I

    int-to-float v3, v4

    mul-float/2addr v3, v2

    int-to-float v5, v0

    mul-float/2addr v3, v5

    int-to-float v5, v1

    div-float/2addr v3, v5

    float-to-int v3, v3

    .line 302
    iget v5, p0, Lcom/igrs/medialib/PlayView;->l_width:I

    if-le v3, v5, :cond_1

    int-to-float v3, v5

    mul-float/2addr v3, v2

    int-to-float v1, v1

    mul-float/2addr v3, v1

    int-to-float v0, v0

    div-float/2addr v3, v0

    float-to-int v4, v3

    move v3, v5

    .line 307
    :cond_1
    :goto_0
    sget-object v0, Lcom/igrs/medialib/PlayView;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "-----resetSurfaceSize->"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " x "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 308
    iget-object v0, p0, Lcom/igrs/medialib/PlayView;->layoutParams:Landroid/widget/RelativeLayout$LayoutParams;

    iput v3, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 309
    iget-object v0, p0, Lcom/igrs/medialib/PlayView;->layoutParams:Landroid/widget/RelativeLayout$LayoutParams;

    iput v4, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 310
    iget-object v0, p0, Lcom/igrs/medialib/PlayView;->uiHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method

.method public setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    .locals 4

    const-string v0, "-----setLayoutParams->"

    .line 105
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 107
    :try_start_0
    iget v1, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 108
    iget p1, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 109
    sget-object v2, Lcom/igrs/medialib/PlayView;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " x "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, -0x1

    if-eq v1, v0, :cond_0

    const/4 v2, -0x2

    if-eq v1, v2, :cond_0

    if-eq p1, v0, :cond_0

    if-eq p1, v2, :cond_0

    .line 111
    iput v1, p0, Lcom/igrs/medialib/PlayView;->l_width:I

    .line 112
    iput p1, p0, Lcom/igrs/medialib/PlayView;->l_height:I

    .line 113
    invoke-virtual {p0}, Lcom/igrs/medialib/PlayView;->resetSurfaceSize()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method public setSizeChangedListener(Lcom/igrs/medialib/PlayView$ISizeChangedListener;)V
    .locals 0

    .line 325
    iput-object p1, p0, Lcom/igrs/medialib/PlayView;->sizeChangedListener:Lcom/igrs/medialib/PlayView$ISizeChangedListener;

    return-void
.end method
