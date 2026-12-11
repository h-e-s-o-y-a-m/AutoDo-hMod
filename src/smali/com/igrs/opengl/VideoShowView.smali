.class public Lcom/igrs/opengl/VideoShowView;
.super Landroid/view/SurfaceView;
.source "VideoShowView.java"

# interfaces
.implements Landroid/view/SurfaceHolder$Callback;


# instance fields
.field private final context:Landroid/content/Context;

.field private height:I

.field private showRenderer:Lcom/igrs/opengl/ShowRenderer_bak;

.field private width:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 20
    invoke-direct {p0, p1, v0}, Lcom/igrs/opengl/VideoShowView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 24
    invoke-direct {p0, p1, p2, v0}, Lcom/igrs/opengl/VideoShowView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 28
    invoke-direct {p0, p1, p2, p3}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 29
    iput-object p1, p0, Lcom/igrs/opengl/VideoShowView;->context:Landroid/content/Context;

    .line 30
    invoke-direct {p0}, Lcom/igrs/opengl/VideoShowView;->init()V

    return-void
.end method

.method private init()V
    .locals 2

    .line 34
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "VideoShowView->init----width:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/igrs/opengl/VideoShowView;->width:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "------->height:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/igrs/opengl/VideoShowView;->height:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 35
    invoke-virtual {p0}, Lcom/igrs/opengl/VideoShowView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    invoke-interface {v0, p0}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    return-void
.end method


# virtual methods
.method public surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .locals 0

    .line 48
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "VideoShowView->onSurfaceChanged----width:"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "------->height:"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 49
    iput p3, p0, Lcom/igrs/opengl/VideoShowView;->width:I

    .line 50
    iput p4, p0, Lcom/igrs/opengl/VideoShowView;->height:I

    .line 51
    iget-object p1, p0, Lcom/igrs/opengl/VideoShowView;->showRenderer:Lcom/igrs/opengl/ShowRenderer_bak;

    if-eqz p1, :cond_0

    invoke-virtual {p1, p3, p4}, Lcom/igrs/opengl/ShowRenderer_bak;->adjustCodecSize(II)V

    :cond_0
    return-void
.end method

.method public surfaceCreated(Landroid/view/SurfaceHolder;)V
    .locals 2

    .line 40
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "VideoShowView->surfaceCreated----width:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/igrs/opengl/VideoShowView;->width:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "------->height:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/igrs/opengl/VideoShowView;->height:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 42
    new-instance v0, Lcom/igrs/opengl/ShowRenderer_bak;

    invoke-interface {p1}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/igrs/opengl/ShowRenderer_bak;-><init>(Landroid/view/Surface;)V

    iput-object v0, p0, Lcom/igrs/opengl/VideoShowView;->showRenderer:Lcom/igrs/opengl/ShowRenderer_bak;

    .line 43
    invoke-virtual {v0}, Lcom/igrs/opengl/ShowRenderer_bak;->startRecording()V

    return-void
.end method

.method public surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .locals 1

    .line 56
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "VideoShowView->surfaceDestroyed----width:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lcom/igrs/opengl/VideoShowView;->width:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "------->height:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v0, p0, Lcom/igrs/opengl/VideoShowView;->height:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 58
    iget-object p1, p0, Lcom/igrs/opengl/VideoShowView;->showRenderer:Lcom/igrs/opengl/ShowRenderer_bak;

    if-eqz p1, :cond_0

    .line 59
    invoke-virtual {p1}, Lcom/igrs/opengl/ShowRenderer_bak;->destroy()V

    const/4 p1, 0x0

    .line 60
    iput-object p1, p0, Lcom/igrs/opengl/VideoShowView;->showRenderer:Lcom/igrs/opengl/ShowRenderer_bak;

    :cond_0
    return-void
.end method
