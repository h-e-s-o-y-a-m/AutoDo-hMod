.class Lcom/igrs/medialib/TestDecoderService$FloatingOnTouchListener;
.super Ljava/lang/Object;
.source "TestDecoderService.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/medialib/TestDecoderService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FloatingOnTouchListener"
.end annotation


# instance fields
.field private clickTime:J

.field final synthetic this$0:Lcom/igrs/medialib/TestDecoderService;

.field private x:I

.field private y:I


# direct methods
.method private constructor <init>(Lcom/igrs/medialib/TestDecoderService;)V
    .locals 2

    .line 60
    iput-object p1, p0, Lcom/igrs/medialib/TestDecoderService$FloatingOnTouchListener;->this$0:Lcom/igrs/medialib/TestDecoderService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 64
    iput-wide v0, p0, Lcom/igrs/medialib/TestDecoderService$FloatingOnTouchListener;->clickTime:J

    return-void
.end method

.method synthetic constructor <init>(Lcom/igrs/medialib/TestDecoderService;Lcom/igrs/medialib/TestDecoderService$1;)V
    .locals 0

    .line 60
    invoke-direct {p0, p1}, Lcom/igrs/medialib/TestDecoderService$FloatingOnTouchListener;-><init>(Lcom/igrs/medialib/TestDecoderService;)V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2

    .line 68
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-eqz p1, :cond_2

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    goto/16 :goto_0

    .line 75
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    float-to-int p1, p1

    .line 76
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    float-to-int p2, p2

    .line 77
    iget v0, p0, Lcom/igrs/medialib/TestDecoderService$FloatingOnTouchListener;->x:I

    sub-int v0, p1, v0

    .line 78
    iget v1, p0, Lcom/igrs/medialib/TestDecoderService$FloatingOnTouchListener;->y:I

    sub-int v1, p2, v1

    .line 79
    iput p1, p0, Lcom/igrs/medialib/TestDecoderService$FloatingOnTouchListener;->x:I

    .line 80
    iput p2, p0, Lcom/igrs/medialib/TestDecoderService$FloatingOnTouchListener;->y:I

    .line 85
    iget-object p1, p0, Lcom/igrs/medialib/TestDecoderService$FloatingOnTouchListener;->this$0:Lcom/igrs/medialib/TestDecoderService;

    invoke-static {p1}, Lcom/igrs/medialib/TestDecoderService;->access$000(Lcom/igrs/medialib/TestDecoderService;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    iget-object p2, p0, Lcom/igrs/medialib/TestDecoderService$FloatingOnTouchListener;->this$0:Lcom/igrs/medialib/TestDecoderService;

    invoke-static {p2}, Lcom/igrs/medialib/TestDecoderService;->access$000(Lcom/igrs/medialib/TestDecoderService;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p2

    iget p2, p2, Landroid/view/WindowManager$LayoutParams;->x:I

    add-int/2addr p2, v0

    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 86
    iget-object p1, p0, Lcom/igrs/medialib/TestDecoderService$FloatingOnTouchListener;->this$0:Lcom/igrs/medialib/TestDecoderService;

    invoke-static {p1}, Lcom/igrs/medialib/TestDecoderService;->access$000(Lcom/igrs/medialib/TestDecoderService;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    iget-object p2, p0, Lcom/igrs/medialib/TestDecoderService$FloatingOnTouchListener;->this$0:Lcom/igrs/medialib/TestDecoderService;

    invoke-static {p2}, Lcom/igrs/medialib/TestDecoderService;->access$000(Lcom/igrs/medialib/TestDecoderService;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p2

    iget p2, p2, Landroid/view/WindowManager$LayoutParams;->y:I

    add-int/2addr p2, v1

    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 88
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "FloatWindowService ACTION_MOVE---->x:"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/igrs/medialib/TestDecoderService$FloatingOnTouchListener;->this$0:Lcom/igrs/medialib/TestDecoderService;

    invoke-static {p2}, Lcom/igrs/medialib/TestDecoderService;->access$000(Lcom/igrs/medialib/TestDecoderService;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p2

    iget p2, p2, Landroid/view/WindowManager$LayoutParams;->x:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " w:"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, p0, Lcom/igrs/medialib/TestDecoderService$FloatingOnTouchListener;->this$0:Lcom/igrs/medialib/TestDecoderService;

    invoke-static {p2}, Lcom/igrs/medialib/TestDecoderService;->access$000(Lcom/igrs/medialib/TestDecoderService;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p2

    iget p2, p2, Landroid/view/WindowManager$LayoutParams;->width:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 91
    iget-object p1, p0, Lcom/igrs/medialib/TestDecoderService$FloatingOnTouchListener;->this$0:Lcom/igrs/medialib/TestDecoderService;

    invoke-static {p1}, Lcom/igrs/medialib/TestDecoderService;->access$200(Lcom/igrs/medialib/TestDecoderService;)Landroid/view/WindowManager;

    move-result-object p1

    iget-object p2, p0, Lcom/igrs/medialib/TestDecoderService$FloatingOnTouchListener;->this$0:Lcom/igrs/medialib/TestDecoderService;

    invoke-static {p2}, Lcom/igrs/medialib/TestDecoderService;->access$100(Lcom/igrs/medialib/TestDecoderService;)Landroid/view/TextureView;

    move-result-object p2

    iget-object v0, p0, Lcom/igrs/medialib/TestDecoderService$FloatingOnTouchListener;->this$0:Lcom/igrs/medialib/TestDecoderService;

    invoke-static {v0}, Lcom/igrs/medialib/TestDecoderService;->access$000(Lcom/igrs/medialib/TestDecoderService;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    invoke-interface {p1, p2, v0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    .line 95
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iget-wide v0, p0, Lcom/igrs/medialib/TestDecoderService$FloatingOnTouchListener;->clickTime:J

    sub-long/2addr p1, v0

    const-wide/16 v0, 0xc8

    cmp-long p1, p1, v0

    if-gez p1, :cond_3

    .line 97
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "FloatWindowService exitHandler---->ACTION_UP "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    goto :goto_0

    .line 70
    :cond_2
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lcom/igrs/medialib/TestDecoderService$FloatingOnTouchListener;->x:I

    .line 71
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lcom/igrs/medialib/TestDecoderService$FloatingOnTouchListener;->y:I

    .line 72
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/igrs/medialib/TestDecoderService$FloatingOnTouchListener;->clickTime:J

    :cond_3
    :goto_0
    const/4 p1, 0x0

    return p1
.end method
