.class public Lcom/igrs/freelink/util/IgrsToast;
.super Ljava/lang/Object;
.source "IgrsToast.java"


# static fields
.field private static volatile instance:Lcom/igrs/freelink/util/IgrsToast;


# instance fields
.field private mContext:Landroid/app/Application;

.field private toast:Lcom/hjq/xtoast/XToast;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    invoke-static {}, Lcom/igrs/common/AppConfigure;->getApplication()Landroid/app/Application;

    move-result-object v0

    iput-object v0, p0, Lcom/igrs/freelink/util/IgrsToast;->mContext:Landroid/app/Application;

    return-void
.end method

.method public static getInstance()Lcom/igrs/freelink/util/IgrsToast;
    .locals 2

    .line 22
    sget-object v0, Lcom/igrs/freelink/util/IgrsToast;->instance:Lcom/igrs/freelink/util/IgrsToast;

    if-nez v0, :cond_1

    .line 23
    const-class v0, Lcom/igrs/freelink/util/IgrsToast;

    monitor-enter v0

    .line 24
    :try_start_0
    sget-object v1, Lcom/igrs/freelink/util/IgrsToast;->instance:Lcom/igrs/freelink/util/IgrsToast;

    if-nez v1, :cond_0

    .line 25
    new-instance v1, Lcom/igrs/freelink/util/IgrsToast;

    invoke-direct {v1}, Lcom/igrs/freelink/util/IgrsToast;-><init>()V

    sput-object v1, Lcom/igrs/freelink/util/IgrsToast;->instance:Lcom/igrs/freelink/util/IgrsToast;

    .line 27
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 29
    :cond_1
    :goto_0
    sget-object v0, Lcom/igrs/freelink/util/IgrsToast;->instance:Lcom/igrs/freelink/util/IgrsToast;

    return-object v0
.end method


# virtual methods
.method public close()V
    .locals 1

    .line 108
    iget-object v0, p0, Lcom/igrs/freelink/util/IgrsToast;->toast:Lcom/hjq/xtoast/XToast;

    if-eqz v0, :cond_0

    .line 109
    invoke-virtual {v0}, Lcom/hjq/xtoast/XToast;->cancel()V

    :cond_0
    return-void
.end method

.method public init(Landroid/app/Application;)Lcom/igrs/freelink/util/IgrsToast;
    .locals 3

    .line 37
    iget-object v0, p0, Lcom/igrs/freelink/util/IgrsToast;->toast:Lcom/hjq/xtoast/XToast;

    if-eqz v0, :cond_0

    .line 38
    invoke-virtual {v0}, Lcom/hjq/xtoast/XToast;->cancel()V

    .line 40
    :cond_0
    new-instance v0, Lcom/hjq/xtoast/XToast;

    invoke-direct {v0, p1}, Lcom/hjq/xtoast/XToast;-><init>(Landroid/app/Application;)V

    const v1, 0x7f0b0046

    invoke-virtual {v0, v1}, Lcom/hjq/xtoast/XToast;->setContentView(I)Lcom/hjq/xtoast/XToast;

    move-result-object v0

    iput-object v0, p0, Lcom/igrs/freelink/util/IgrsToast;->toast:Lcom/hjq/xtoast/XToast;

    const v1, 0x7f080107

    .line 41
    invoke-virtual {v0, v1}, Lcom/hjq/xtoast/XToast;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p1}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    const/4 v1, 0x1

    const/high16 v2, 0x40400000    # 3.0f

    invoke-static {v1, v2, p1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    invoke-virtual {v0, p1}, Landroid/view/View;->setZ(F)V

    .line 48
    iget-object p1, p0, Lcom/igrs/freelink/util/IgrsToast;->toast:Lcom/hjq/xtoast/XToast;

    const/16 v0, 0x50

    invoke-virtual {p1, v0}, Lcom/hjq/xtoast/XToast;->setGravity(I)Lcom/hjq/xtoast/XToast;

    move-result-object p1

    .line 49
    invoke-virtual {p1}, Lcom/hjq/xtoast/XToast;->show()V

    .line 50
    invoke-static {}, Lcom/igrs/freelink/util/IgrsToast;->getInstance()Lcom/igrs/freelink/util/IgrsToast;

    move-result-object p1

    return-object p1
.end method

.method public showToast(Landroid/app/Application;Ljava/lang/String;)V
    .locals 2

    .line 53
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/util/IgrsToast;->init(Landroid/app/Application;)Lcom/igrs/freelink/util/IgrsToast;

    .line 54
    iget-object p1, p0, Lcom/igrs/freelink/util/IgrsToast;->toast:Lcom/hjq/xtoast/XToast;

    const v0, 0x1020006

    invoke-virtual {p1, v0}, Lcom/hjq/xtoast/XToast;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 55
    iget-object p1, p0, Lcom/igrs/freelink/util/IgrsToast;->toast:Lcom/hjq/xtoast/XToast;

    const v1, 0x7f080189

    invoke-virtual {p1, v1}, Lcom/hjq/xtoast/XToast;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 56
    iget-object p1, p0, Lcom/igrs/freelink/util/IgrsToast;->toast:Lcom/hjq/xtoast/XToast;

    const/16 v0, 0x5dc

    invoke-virtual {p1, v0}, Lcom/hjq/xtoast/XToast;->setDuration(I)Lcom/hjq/xtoast/XToast;

    move-result-object p1

    const v0, 0x102000b

    .line 57
    invoke-virtual {p1, v0, p2}, Lcom/hjq/xtoast/XToast;->setText(ILjava/lang/CharSequence;)Lcom/hjq/xtoast/XToast;

    move-result-object p1

    .line 58
    invoke-virtual {p1}, Lcom/hjq/xtoast/XToast;->show()V

    return-void
.end method

.method public showToast(Landroid/app/Application;Ljava/lang/String;I)V
    .locals 2

    .line 64
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/util/IgrsToast;->init(Landroid/app/Application;)Lcom/igrs/freelink/util/IgrsToast;

    .line 65
    iget-object p1, p0, Lcom/igrs/freelink/util/IgrsToast;->toast:Lcom/hjq/xtoast/XToast;

    const v0, 0x1020006

    invoke-virtual {p1, v0}, Lcom/hjq/xtoast/XToast;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 66
    iget-object p1, p0, Lcom/igrs/freelink/util/IgrsToast;->toast:Lcom/hjq/xtoast/XToast;

    const v1, 0x7f080189

    invoke-virtual {p1, v1}, Lcom/hjq/xtoast/XToast;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 67
    iget-object p1, p0, Lcom/igrs/freelink/util/IgrsToast;->toast:Lcom/hjq/xtoast/XToast;

    invoke-virtual {p1, p3}, Lcom/hjq/xtoast/XToast;->setDuration(I)Lcom/hjq/xtoast/XToast;

    move-result-object p1

    const p3, 0x102000b

    .line 68
    invoke-virtual {p1, p3, p2}, Lcom/hjq/xtoast/XToast;->setText(ILjava/lang/CharSequence;)Lcom/hjq/xtoast/XToast;

    move-result-object p1

    .line 69
    invoke-virtual {p1}, Lcom/hjq/xtoast/XToast;->show()V

    return-void
.end method

.method public showToast(Ljava/lang/String;)V
    .locals 1

    .line 61
    iget-object v0, p0, Lcom/igrs/freelink/util/IgrsToast;->mContext:Landroid/app/Application;

    invoke-virtual {p0, v0, p1}, Lcom/igrs/freelink/util/IgrsToast;->showToast(Landroid/app/Application;Ljava/lang/String;)V

    return-void
.end method

.method public showToast_error(Landroid/app/Activity;Ljava/lang/String;I)V
    .locals 0

    .line 83
    invoke-virtual {p1}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object p1

    invoke-virtual {p0, p1, p2, p3}, Lcom/igrs/freelink/util/IgrsToast;->showToast_error(Landroid/app/Application;Ljava/lang/String;I)V

    return-void
.end method

.method public showToast_error(Landroid/app/Application;Ljava/lang/String;I)V
    .locals 3

    .line 73
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "showToast_error ->msg:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    new-instance v1, Ljava/lang/Exception;

    const-string v2, "test"

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 74
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/util/IgrsToast;->init(Landroid/app/Application;)Lcom/igrs/freelink/util/IgrsToast;

    .line 75
    iget-object p1, p0, Lcom/igrs/freelink/util/IgrsToast;->toast:Lcom/hjq/xtoast/XToast;

    const v0, 0x1020006

    invoke-virtual {p1, v0}, Lcom/hjq/xtoast/XToast;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 76
    iget-object p1, p0, Lcom/igrs/freelink/util/IgrsToast;->toast:Lcom/hjq/xtoast/XToast;

    const v1, 0x7f080189

    invoke-virtual {p1, v1}, Lcom/hjq/xtoast/XToast;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/16 v1, 0x8

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 77
    iget-object p1, p0, Lcom/igrs/freelink/util/IgrsToast;->toast:Lcom/hjq/xtoast/XToast;

    invoke-virtual {p1, p3}, Lcom/hjq/xtoast/XToast;->setDuration(I)Lcom/hjq/xtoast/XToast;

    move-result-object p1

    const p3, 0x7f0700ed

    .line 78
    invoke-virtual {p1, v0, p3}, Lcom/hjq/xtoast/XToast;->setImageDrawable(II)Lcom/hjq/xtoast/XToast;

    move-result-object p1

    const p3, 0x102000b

    .line 79
    invoke-virtual {p1, p3, p2}, Lcom/hjq/xtoast/XToast;->setText(ILjava/lang/CharSequence;)Lcom/hjq/xtoast/XToast;

    move-result-object p1

    .line 80
    invoke-virtual {p1}, Lcom/hjq/xtoast/XToast;->show()V

    return-void
.end method

.method public showToast_icon(Landroid/app/Activity;Ljava/lang/String;II)V
    .locals 0

    .line 96
    invoke-virtual {p1}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object p1

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/igrs/freelink/util/IgrsToast;->showToast_icon(Landroid/app/Application;Ljava/lang/String;II)V

    return-void
.end method

.method public showToast_icon(Landroid/app/Application;Ljava/lang/String;II)V
    .locals 2

    .line 86
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/util/IgrsToast;->init(Landroid/app/Application;)Lcom/igrs/freelink/util/IgrsToast;

    .line 87
    iget-object p1, p0, Lcom/igrs/freelink/util/IgrsToast;->toast:Lcom/hjq/xtoast/XToast;

    const v0, 0x1020006

    invoke-virtual {p1, v0}, Lcom/hjq/xtoast/XToast;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 88
    iget-object p1, p0, Lcom/igrs/freelink/util/IgrsToast;->toast:Lcom/hjq/xtoast/XToast;

    const v1, 0x7f080189

    invoke-virtual {p1, v1}, Lcom/hjq/xtoast/XToast;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/16 v1, 0x8

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 89
    iget-object p1, p0, Lcom/igrs/freelink/util/IgrsToast;->toast:Lcom/hjq/xtoast/XToast;

    invoke-virtual {p1, p3}, Lcom/hjq/xtoast/XToast;->setDuration(I)Lcom/hjq/xtoast/XToast;

    move-result-object p1

    .line 90
    invoke-virtual {p1, v0, p4}, Lcom/hjq/xtoast/XToast;->setImageDrawable(II)Lcom/hjq/xtoast/XToast;

    move-result-object p1

    const p3, 0x102000b

    .line 91
    invoke-virtual {p1, p3, p2}, Lcom/hjq/xtoast/XToast;->setText(ILjava/lang/CharSequence;)Lcom/hjq/xtoast/XToast;

    move-result-object p1

    .line 92
    invoke-virtual {p1}, Lcom/hjq/xtoast/XToast;->show()V

    return-void
.end method

.method public showToast_load(Landroid/app/Application;Ljava/lang/String;I)V
    .locals 1

    .line 100
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/util/IgrsToast;->init(Landroid/app/Application;)Lcom/igrs/freelink/util/IgrsToast;

    .line 101
    iget-object p1, p0, Lcom/igrs/freelink/util/IgrsToast;->toast:Lcom/hjq/xtoast/XToast;

    const v0, 0x1020006

    invoke-virtual {p1, v0}, Lcom/hjq/xtoast/XToast;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 102
    iget-object p1, p0, Lcom/igrs/freelink/util/IgrsToast;->toast:Lcom/hjq/xtoast/XToast;

    const v0, 0x7f080189

    invoke-virtual {p1, v0}, Lcom/hjq/xtoast/XToast;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 103
    iget-object p1, p0, Lcom/igrs/freelink/util/IgrsToast;->toast:Lcom/hjq/xtoast/XToast;

    invoke-virtual {p1, p3}, Lcom/hjq/xtoast/XToast;->setDuration(I)Lcom/hjq/xtoast/XToast;

    move-result-object p1

    const p3, 0x102000b

    .line 104
    invoke-virtual {p1, p3, p2}, Lcom/hjq/xtoast/XToast;->setText(ILjava/lang/CharSequence;)Lcom/hjq/xtoast/XToast;

    move-result-object p1

    .line 105
    invoke-virtual {p1}, Lcom/hjq/xtoast/XToast;->show()V

    return-void
.end method
