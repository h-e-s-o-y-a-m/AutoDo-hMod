.class Lcom/igrs/medialib/ScreenRecordMP4Service_sys$3;
.super Ljava/lang/Object;
.source "ScreenRecordMP4Service_sys.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/medialib/ScreenRecordMP4Service_sys;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field cnt:I

.field final count:I

.field isShow:Z

.field final synthetic this$0:Lcom/igrs/medialib/ScreenRecordMP4Service_sys;


# direct methods
.method constructor <init>(Lcom/igrs/medialib/ScreenRecordMP4Service_sys;)V
    .locals 0

    .line 469
    iput-object p1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys$3;->this$0:Lcom/igrs/medialib/ScreenRecordMP4Service_sys;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 470
    iput p1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys$3;->cnt:I

    .line 471
    iput-boolean p1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys$3;->isShow:Z

    .line 472
    iput p1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys$3;->count:I

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 4

    .line 476
    iget-object p1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys$3;->this$0:Lcom/igrs/medialib/ScreenRecordMP4Service_sys;

    invoke-static {p1}, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->access$100(Lcom/igrs/medialib/ScreenRecordMP4Service_sys;)Landroid/widget/ImageView;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys$3;->this$0:Lcom/igrs/medialib/ScreenRecordMP4Service_sys;

    invoke-static {p1}, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->access$200(Lcom/igrs/medialib/ScreenRecordMP4Service_sys;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_2

    .line 479
    :cond_0
    iget p1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys$3;->cnt:I

    add-int/lit8 v1, p1, 0x1

    iput v1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys$3;->cnt:I

    rem-int/lit8 p1, p1, 0x4

    const/high16 v1, 0x3f800000    # 1.0f

    if-nez p1, :cond_2

    .line 480
    iget-boolean p1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys$3;->isShow:Z

    if-eqz p1, :cond_1

    .line 481
    iget-object p1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys$3;->this$0:Lcom/igrs/medialib/ScreenRecordMP4Service_sys;

    invoke-static {p1}, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->access$100(Lcom/igrs/medialib/ScreenRecordMP4Service_sys;)Landroid/widget/ImageView;

    move-result-object p1

    const v2, 0x3f4ccccd    # 0.8f

    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setAlpha(F)V

    goto :goto_0

    .line 483
    :cond_1
    iget-object p1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys$3;->this$0:Lcom/igrs/medialib/ScreenRecordMP4Service_sys;

    invoke-static {p1}, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->access$100(Lcom/igrs/medialib/ScreenRecordMP4Service_sys;)Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 485
    :goto_0
    iget-boolean p1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys$3;->isShow:Z

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys$3;->isShow:Z

    .line 487
    :cond_2
    iget-object p1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys$3;->this$0:Lcom/igrs/medialib/ScreenRecordMP4Service_sys;

    invoke-static {p1}, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->access$100(Lcom/igrs/medialib/ScreenRecordMP4Service_sys;)Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/ImageView;->getAlpha()F

    move-result p1

    .line 488
    iget v2, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys$3;->cnt:I

    rem-int/lit8 v2, v2, 0x2

    const v3, 0x3c23d70a    # 0.01f

    if-nez v2, :cond_3

    cmpg-float v1, p1, v1

    if-gez v1, :cond_3

    .line 489
    iget-object v1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys$3;->this$0:Lcom/igrs/medialib/ScreenRecordMP4Service_sys;

    invoke-static {v1}, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->access$100(Lcom/igrs/medialib/ScreenRecordMP4Service_sys;)Landroid/widget/ImageView;

    move-result-object v1

    add-float/2addr p1, v3

    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setAlpha(F)V

    goto :goto_1

    .line 491
    :cond_3
    iget-object v1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys$3;->this$0:Lcom/igrs/medialib/ScreenRecordMP4Service_sys;

    invoke-static {v1}, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->access$100(Lcom/igrs/medialib/ScreenRecordMP4Service_sys;)Landroid/widget/ImageView;

    move-result-object v1

    sub-float/2addr p1, v3

    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 493
    :goto_1
    iget-object p1, p0, Lcom/igrs/medialib/ScreenRecordMP4Service_sys$3;->this$0:Lcom/igrs/medialib/ScreenRecordMP4Service_sys;

    invoke-static {p1}, Lcom/igrs/medialib/ScreenRecordMP4Service_sys;->access$300(Lcom/igrs/medialib/ScreenRecordMP4Service_sys;)Landroid/os/Handler;

    move-result-object p1

    const-wide/16 v1, 0x320

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    :cond_4
    :goto_2
    return v0
.end method
