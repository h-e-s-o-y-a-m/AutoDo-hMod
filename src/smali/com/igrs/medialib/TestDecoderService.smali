.class public Lcom/igrs/medialib/TestDecoderService;
.super Landroid/app/Service;
.source "TestDecoderService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/igrs/medialib/TestDecoderService$FloatingOnTouchListener;
    }
.end annotation


# instance fields
.field decoderCallback:Lcom/igrs/medialib/DecoderCallback;

.field public h264Queue:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue<",
            "[B>;"
        }
    .end annotation
.end field

.field private height:I

.field private layoutParams:Landroid/view/WindowManager$LayoutParams;

.field private runOnUiThread:Landroid/os/Handler;

.field private screenRecordCallback:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

.field private textureView:Landroid/view/TextureView;

.field private width:I

.field private windowManager:Landroid/view/WindowManager;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 28
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    const/4 v0, 0x0

    .line 30
    iput-object v0, p0, Lcom/igrs/medialib/TestDecoderService;->windowManager:Landroid/view/WindowManager;

    .line 109
    new-instance v0, Lcom/igrs/medialib/TestDecoderService$1;

    invoke-direct {v0, p0}, Lcom/igrs/medialib/TestDecoderService$1;-><init>(Lcom/igrs/medialib/TestDecoderService;)V

    iput-object v0, p0, Lcom/igrs/medialib/TestDecoderService;->screenRecordCallback:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    .line 151
    new-instance v0, Lcom/igrs/medialib/TestDecoderService$2;

    invoke-direct {v0, p0}, Lcom/igrs/medialib/TestDecoderService$2;-><init>(Lcom/igrs/medialib/TestDecoderService;)V

    iput-object v0, p0, Lcom/igrs/medialib/TestDecoderService;->decoderCallback:Lcom/igrs/medialib/DecoderCallback;

    .line 187
    new-instance v0, Landroid/os/Handler;

    new-instance v1, Lcom/igrs/medialib/TestDecoderService$3;

    invoke-direct {v1, p0}, Lcom/igrs/medialib/TestDecoderService$3;-><init>(Lcom/igrs/medialib/TestDecoderService;)V

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Handler$Callback;)V

    iput-object v0, p0, Lcom/igrs/medialib/TestDecoderService;->runOnUiThread:Landroid/os/Handler;

    .line 194
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v0, p0, Lcom/igrs/medialib/TestDecoderService;->h264Queue:Ljava/util/concurrent/LinkedBlockingQueue;

    return-void
.end method

.method static synthetic access$000(Lcom/igrs/medialib/TestDecoderService;)Landroid/view/WindowManager$LayoutParams;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/igrs/medialib/TestDecoderService;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    return-object p0
.end method

.method static synthetic access$100(Lcom/igrs/medialib/TestDecoderService;)Landroid/view/TextureView;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/igrs/medialib/TestDecoderService;->textureView:Landroid/view/TextureView;

    return-object p0
.end method

.method static synthetic access$200(Lcom/igrs/medialib/TestDecoderService;)Landroid/view/WindowManager;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/igrs/medialib/TestDecoderService;->windowManager:Landroid/view/WindowManager;

    return-object p0
.end method

.method static synthetic access$300(Lcom/igrs/medialib/TestDecoderService;)Landroid/os/Handler;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/igrs/medialib/TestDecoderService;->runOnUiThread:Landroid/os/Handler;

    return-object p0
.end method

.method private showFloatingWindow()V
    .locals 3

    .line 198
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ScreenRecordService->showFloatingWindow  canDrawOverlays:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 199
    iget-object v0, p0, Lcom/igrs/medialib/TestDecoderService;->textureView:Landroid/view/TextureView;

    if-nez v0, :cond_0

    .line 200
    new-instance v0, Landroid/view/TextureView;

    invoke-direct {v0, p0}, Landroid/view/TextureView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/igrs/medialib/TestDecoderService;->textureView:Landroid/view/TextureView;

    .line 201
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/medialib/TestDecoderService;->screenRecordCallback:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;

    invoke-virtual {v0, v1}, Lcom/igrs/medialib/ScreenRecordManager;->setScreenRecordCallback(Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;)V

    .line 202
    iget-object v0, p0, Lcom/igrs/medialib/TestDecoderService;->textureView:Landroid/view/TextureView;

    new-instance v1, Lcom/igrs/medialib/TestDecoderService$FloatingOnTouchListener;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/igrs/medialib/TestDecoderService$FloatingOnTouchListener;-><init>(Lcom/igrs/medialib/TestDecoderService;Lcom/igrs/medialib/TestDecoderService$1;)V

    invoke-virtual {v0, v1}, Landroid/view/TextureView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 203
    iget-object v0, p0, Lcom/igrs/medialib/TestDecoderService;->textureView:Landroid/view/TextureView;

    new-instance v1, Lcom/igrs/medialib/TestDecoderService$4;

    invoke-direct {v1, p0}, Lcom/igrs/medialib/TestDecoderService$4;-><init>(Lcom/igrs/medialib/TestDecoderService;)V

    invoke-virtual {v0, v1}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 234
    iget-object v0, p0, Lcom/igrs/medialib/TestDecoderService;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x64

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 235
    iget-object v0, p0, Lcom/igrs/medialib/TestDecoderService;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 236
    iget-object v0, p0, Lcom/igrs/medialib/TestDecoderService;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    iget v1, p0, Lcom/igrs/medialib/TestDecoderService;->width:I

    div-int/lit8 v1, v1, 0x4

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 237
    iget-object v0, p0, Lcom/igrs/medialib/TestDecoderService;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    iget v1, p0, Lcom/igrs/medialib/TestDecoderService;->height:I

    div-int/lit8 v1, v1, 0x4

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 238
    iget-object v0, p0, Lcom/igrs/medialib/TestDecoderService;->windowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/igrs/medialib/TestDecoderService;->textureView:Landroid/view/TextureView;

    iget-object v2, p0, Lcom/igrs/medialib/TestDecoderService;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public onCreate()V
    .locals 4

    .line 37
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    const-string v0, "window"

    .line 38
    invoke-virtual {p0, v0}, Lcom/igrs/medialib/TestDecoderService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/igrs/medialib/TestDecoderService;->windowManager:Landroid/view/WindowManager;

    .line 39
    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 40
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    .line 41
    invoke-virtual {v0, v1}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 42
    iget v0, v1, Landroid/graphics/Point;->x:I

    iput v0, p0, Lcom/igrs/medialib/TestDecoderService;->width:I

    .line 43
    iget v0, v1, Landroid/graphics/Point;->y:I

    iput v0, p0, Lcom/igrs/medialib/TestDecoderService;->height:I

    .line 45
    iget v1, p0, Lcom/igrs/medialib/TestDecoderService;->width:I

    if-le v1, v0, :cond_0

    .line 47
    iput v0, p0, Lcom/igrs/medialib/TestDecoderService;->width:I

    .line 48
    iput v1, p0, Lcom/igrs/medialib/TestDecoderService;->height:I

    .line 50
    :cond_0
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {v0}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    iput-object v0, p0, Lcom/igrs/medialib/TestDecoderService;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x7f6

    .line 51
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    .line 52
    iget-object v0, p0, Lcom/igrs/medialib/TestDecoderService;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    const/4 v1, 0x1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->format:I

    .line 53
    iget-object v0, p0, Lcom/igrs/medialib/TestDecoderService;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v2, 0x33

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 54
    iget-object v0, p0, Lcom/igrs/medialib/TestDecoderService;->layoutParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v2, 0x28

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 55
    invoke-direct {p0}, Lcom/igrs/medialib/TestDecoderService;->showFloatingWindow()V

    .line 56
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager;->getInstance()Lcom/igrs/medialib/ScreenRecordManager;

    move-result-object v0

    const/16 v2, 0x780

    const/16 v3, 0x1e

    invoke-virtual {v0, v2, v3, v1}, Lcom/igrs/medialib/ScreenRecordManager;->start(IIZ)V

    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 244
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 245
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ScreenRecordService->onDestroy start exitHandler "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    return-void
.end method
