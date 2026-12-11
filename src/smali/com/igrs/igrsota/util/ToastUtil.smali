.class public Lcom/igrs/igrsota/util/ToastUtil;
.super Ljava/lang/Object;
.source "ToastUtil.java"


# static fields
.field private static volatile util:Lcom/igrs/igrsota/util/ToastUtil;


# instance fields
.field private toast:Landroid/widget/Toast;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/igrs/igrsota/util/ToastUtil;
    .locals 2

    .line 15
    sget-object v0, Lcom/igrs/igrsota/util/ToastUtil;->util:Lcom/igrs/igrsota/util/ToastUtil;

    if-nez v0, :cond_1

    .line 16
    const-class v0, Lcom/igrs/igrsota/util/ToastUtil;

    monitor-enter v0

    .line 17
    :try_start_0
    sget-object v1, Lcom/igrs/igrsota/util/ToastUtil;->util:Lcom/igrs/igrsota/util/ToastUtil;

    if-nez v1, :cond_0

    .line 18
    new-instance v1, Lcom/igrs/igrsota/util/ToastUtil;

    invoke-direct {v1}, Lcom/igrs/igrsota/util/ToastUtil;-><init>()V

    sput-object v1, Lcom/igrs/igrsota/util/ToastUtil;->util:Lcom/igrs/igrsota/util/ToastUtil;

    .line 20
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 22
    :cond_1
    :goto_0
    sget-object v0, Lcom/igrs/igrsota/util/ToastUtil;->util:Lcom/igrs/igrsota/util/ToastUtil;

    return-object v0
.end method


# virtual methods
.method public cancel()V
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/igrs/igrsota/util/ToastUtil;->toast:Landroid/widget/Toast;

    if-eqz v0, :cond_0

    .line 47
    invoke-virtual {v0}, Landroid/widget/Toast;->cancel()V

    :cond_0
    return-void
.end method

.method public init(Landroid/app/Application;)V
    .locals 1

    .line 26
    new-instance v0, Landroid/widget/Toast;

    invoke-direct {v0, p1}, Landroid/widget/Toast;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/igrs/igrsota/util/ToastUtil;->toast:Landroid/widget/Toast;

    return-void
.end method

.method public showLong(Ljava/lang/CharSequence;)V
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/igrs/igrsota/util/ToastUtil;->toast:Landroid/widget/Toast;

    if-eqz v0, :cond_0

    .line 39
    invoke-virtual {v0, p1}, Landroid/widget/Toast;->setText(Ljava/lang/CharSequence;)V

    .line 40
    iget-object p1, p0, Lcom/igrs/igrsota/util/ToastUtil;->toast:Landroid/widget/Toast;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/Toast;->setDuration(I)V

    .line 41
    iget-object p1, p0, Lcom/igrs/igrsota/util/ToastUtil;->toast:Landroid/widget/Toast;

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_0
    return-void
.end method

.method public showShort(Ljava/lang/CharSequence;)V
    .locals 1

    .line 30
    iget-object v0, p0, Lcom/igrs/igrsota/util/ToastUtil;->toast:Landroid/widget/Toast;

    if-eqz v0, :cond_0

    .line 31
    invoke-virtual {v0, p1}, Landroid/widget/Toast;->setText(Ljava/lang/CharSequence;)V

    .line 32
    iget-object p1, p0, Lcom/igrs/igrsota/util/ToastUtil;->toast:Landroid/widget/Toast;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/Toast;->setDuration(I)V

    .line 33
    iget-object p1, p0, Lcom/igrs/igrsota/util/ToastUtil;->toast:Landroid/widget/Toast;

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_0
    return-void
.end method
