.class public Lcom/igrs/dialog/LoadingDialog;
.super Ljava/lang/Object;
.source "LoadingDialog.java"


# instance fields
.field ad:Landroidx/appcompat/app/AlertDialog;

.field private animset:Landroid/view/animation/AnimationSet;

.field context:Landroid/content/Context;

.field private img_waiting:Landroid/widget/ImageView;

.field onCancelListener:Landroid/content/DialogInterface$OnCancelListener;

.field onDismissListener:Landroid/content/DialogInterface$OnDismissListener;

.field txt_state:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 10

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Lcom/igrs/dialog/LoadingDialog;->context:Landroid/content/Context;

    .line 34
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "LoadingDialog >context\uff1a"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 35
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    const v1, 0x7f100462

    invoke-direct {v0, p1, v1}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/igrs/dialog/LoadingDialog;->ad:Landroidx/appcompat/app/AlertDialog;

    .line 36
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog;->show()V

    .line 37
    iget-object v0, p0, Lcom/igrs/dialog/LoadingDialog;->ad:Landroidx/appcompat/app/AlertDialog;

    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 39
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v2, v2, v2}, Landroid/view/View;->setPadding(IIII)V

    const-string v1, "window"

    .line 40
    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    .line 42
    invoke-interface {p1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p1

    .line 43
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    .line 46
    invoke-virtual {p1, v1}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 52
    iget-object p1, p0, Lcom/igrs/dialog/LoadingDialog;->ad:Landroidx/appcompat/app/AlertDialog;

    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    .line 53
    iget v3, v1, Landroid/graphics/Point;->x:I

    iput v3, p1, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 54
    iget v1, v1, Landroid/graphics/Point;->y:I

    iput v1, p1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 55
    iget-object v1, p0, Lcom/igrs/dialog/LoadingDialog;->ad:Landroidx/appcompat/app/AlertDialog;

    invoke-virtual {v1}, Landroidx/appcompat/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    const p1, 0x7f0b003c

    .line 58
    invoke-virtual {v0, p1}, Landroid/view/Window;->setContentView(I)V

    const p1, 0x7f080246

    .line 61
    invoke-virtual {v0, p1}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/igrs/dialog/LoadingDialog;->txt_state:Landroid/widget/TextView;

    const p1, 0x7f08011a

    .line 62
    invoke-virtual {v0, p1}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/igrs/dialog/LoadingDialog;->img_waiting:Landroid/widget/ImageView;

    .line 66
    :try_start_0
    iget-object p1, p0, Lcom/igrs/dialog/LoadingDialog;->animset:Landroid/view/animation/AnimationSet;

    if-eqz p1, :cond_0

    .line 67
    invoke-virtual {p1}, Landroid/view/animation/AnimationSet;->cancel()V

    .line 69
    :cond_0
    new-instance p1, Landroid/view/animation/AnimationSet;

    invoke-direct {p1, v2}, Landroid/view/animation/AnimationSet;-><init>(Z)V

    iput-object p1, p0, Lcom/igrs/dialog/LoadingDialog;->animset:Landroid/view/animation/AnimationSet;

    .line 70
    new-instance p1, Landroid/view/animation/RotateAnimation;

    const/4 v4, 0x0

    const/high16 v5, 0x43b40000    # 360.0f

    const/4 v6, 0x1

    const/high16 v7, 0x3f000000    # 0.5f

    const/4 v8, 0x1

    const/high16 v9, 0x3f000000    # 0.5f

    move-object v3, p1

    invoke-direct/range {v3 .. v9}, Landroid/view/animation/RotateAnimation;-><init>(FFIFIF)V

    const-wide/16 v0, 0x708

    .line 71
    invoke-virtual {p1, v0, v1}, Landroid/view/animation/RotateAnimation;->setDuration(J)V

    .line 72
    new-instance v0, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v0}, Landroid/view/animation/LinearInterpolator;-><init>()V

    .line 73
    invoke-virtual {p1, v0}, Landroid/view/animation/RotateAnimation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    const/16 v0, 0x2710

    .line 74
    invoke-virtual {p1, v0}, Landroid/view/animation/RotateAnimation;->setRepeatCount(I)V

    const/4 v0, 0x1

    .line 75
    invoke-virtual {p1, v0}, Landroid/view/animation/RotateAnimation;->setFillAfter(Z)V

    .line 76
    iget-object v0, p0, Lcom/igrs/dialog/LoadingDialog;->animset:Landroid/view/animation/AnimationSet;

    invoke-virtual {v0, p1}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 77
    iget-object p1, p0, Lcom/igrs/dialog/LoadingDialog;->img_waiting:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/igrs/dialog/LoadingDialog;->animset:Landroid/view/animation/AnimationSet;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 82
    :catch_0
    iget-object p1, p0, Lcom/igrs/dialog/LoadingDialog;->ad:Landroidx/appcompat/app/AlertDialog;

    new-instance v0, Lcom/igrs/dialog/LoadingDialog$1;

    invoke-direct {v0, p0}, Lcom/igrs/dialog/LoadingDialog$1;-><init>(Lcom/igrs/dialog/LoadingDialog;)V

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AlertDialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 90
    iget-object p1, p0, Lcom/igrs/dialog/LoadingDialog;->ad:Landroidx/appcompat/app/AlertDialog;

    new-instance v0, Lcom/igrs/dialog/LoadingDialog$2;

    invoke-direct {v0, p0}, Lcom/igrs/dialog/LoadingDialog$2;-><init>(Lcom/igrs/dialog/LoadingDialog;)V

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    return-void
.end method

.method static synthetic access$000(Lcom/igrs/dialog/LoadingDialog;)Landroid/view/animation/AnimationSet;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/igrs/dialog/LoadingDialog;->animset:Landroid/view/animation/AnimationSet;

    return-object p0
.end method


# virtual methods
.method public dismiss()V
    .locals 1

    .line 163
    iget-object v0, p0, Lcom/igrs/dialog/LoadingDialog;->animset:Landroid/view/animation/AnimationSet;

    if-eqz v0, :cond_0

    .line 164
    invoke-virtual {v0}, Landroid/view/animation/AnimationSet;->cancel()V

    const/4 v0, 0x0

    .line 165
    iput-object v0, p0, Lcom/igrs/dialog/LoadingDialog;->animset:Landroid/view/animation/AnimationSet;

    .line 167
    :cond_0
    iget-object v0, p0, Lcom/igrs/dialog/LoadingDialog;->ad:Landroidx/appcompat/app/AlertDialog;

    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    return-void
.end method

.method public setCancelable(Z)Lcom/igrs/dialog/LoadingDialog;
    .locals 1

    .line 135
    iget-object v0, p0, Lcom/igrs/dialog/LoadingDialog;->ad:Landroidx/appcompat/app/AlertDialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Landroidx/appcompat/app/AlertDialog;->setCancelable(Z)V

    :cond_0
    return-object p0
.end method

.method public setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Lcom/igrs/dialog/LoadingDialog;
    .locals 0

    .line 107
    iput-object p1, p0, Lcom/igrs/dialog/LoadingDialog;->onCancelListener:Landroid/content/DialogInterface$OnCancelListener;

    return-object p0
.end method

.method public setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)Lcom/igrs/dialog/LoadingDialog;
    .locals 0

    .line 114
    iput-object p1, p0, Lcom/igrs/dialog/LoadingDialog;->onDismissListener:Landroid/content/DialogInterface$OnDismissListener;

    return-object p0
.end method

.method public setTitle(I)Lcom/igrs/dialog/LoadingDialog;
    .locals 1

    .line 119
    iget-object v0, p0, Lcom/igrs/dialog/LoadingDialog;->txt_state:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(I)V

    return-object p0
.end method

.method public setTitle(Ljava/lang/String;)Lcom/igrs/dialog/LoadingDialog;
    .locals 2

    .line 125
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 126
    iget-object v0, p0, Lcom/igrs/dialog/LoadingDialog;->txt_state:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 127
    iget-object v0, p0, Lcom/igrs/dialog/LoadingDialog;->txt_state:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 129
    :cond_0
    iget-object p1, p0, Lcom/igrs/dialog/LoadingDialog;->txt_state:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_0
    return-object p0
.end method

.method public show()Lcom/igrs/dialog/LoadingDialog;
    .locals 9

    .line 141
    :try_start_0
    iget-object v0, p0, Lcom/igrs/dialog/LoadingDialog;->animset:Landroid/view/animation/AnimationSet;

    if-eqz v0, :cond_0

    .line 142
    invoke-virtual {v0}, Landroid/view/animation/AnimationSet;->cancel()V

    .line 144
    :cond_0
    new-instance v0, Landroid/view/animation/AnimationSet;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/view/animation/AnimationSet;-><init>(Z)V

    iput-object v0, p0, Lcom/igrs/dialog/LoadingDialog;->animset:Landroid/view/animation/AnimationSet;

    .line 145
    new-instance v0, Landroid/view/animation/RotateAnimation;

    const/4 v3, 0x0

    const/high16 v4, 0x43b40000    # 360.0f

    const/4 v5, 0x1

    const/high16 v6, 0x3f000000    # 0.5f

    const/4 v7, 0x1

    const/high16 v8, 0x3f000000    # 0.5f

    move-object v2, v0

    invoke-direct/range {v2 .. v8}, Landroid/view/animation/RotateAnimation;-><init>(FFIFIF)V

    const-wide/16 v1, 0x708

    .line 146
    invoke-virtual {v0, v1, v2}, Landroid/view/animation/RotateAnimation;->setDuration(J)V

    .line 147
    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    .line 148
    invoke-virtual {v0, v1}, Landroid/view/animation/RotateAnimation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    const/16 v1, 0x2710

    .line 149
    invoke-virtual {v0, v1}, Landroid/view/animation/RotateAnimation;->setRepeatCount(I)V

    const/4 v1, 0x1

    .line 150
    invoke-virtual {v0, v1}, Landroid/view/animation/RotateAnimation;->setFillAfter(Z)V

    .line 151
    iget-object v1, p0, Lcom/igrs/dialog/LoadingDialog;->animset:Landroid/view/animation/AnimationSet;

    invoke-virtual {v1, v0}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 152
    iget-object v0, p0, Lcom/igrs/dialog/LoadingDialog;->img_waiting:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/igrs/dialog/LoadingDialog;->animset:Landroid/view/animation/AnimationSet;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object p0
.end method
