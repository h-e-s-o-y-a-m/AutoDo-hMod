.class Lcom/igrs/igrsota/VersionHelper$1;
.super Ljava/util/TimerTask;
.source "VersionHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/igrsota/VersionHelper;-><init>(Landroid/app/Activity;Lcom/igrs/igrsota/entity/CheckParams;Lcom/igrs/igrsota/VersionHelper$VersionBack;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/igrsota/VersionHelper;

.field final synthetic val$context:Landroid/app/Activity;

.field final synthetic val$versionBack:Lcom/igrs/igrsota/VersionHelper$VersionBack;


# direct methods
.method constructor <init>(Lcom/igrs/igrsota/VersionHelper;Lcom/igrs/igrsota/VersionHelper$VersionBack;Landroid/app/Activity;)V
    .locals 0

    .line 105
    iput-object p1, p0, Lcom/igrs/igrsota/VersionHelper$1;->this$0:Lcom/igrs/igrsota/VersionHelper;

    iput-object p2, p0, Lcom/igrs/igrsota/VersionHelper$1;->val$versionBack:Lcom/igrs/igrsota/VersionHelper$VersionBack;

    iput-object p3, p0, Lcom/igrs/igrsota/VersionHelper$1;->val$context:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 108
    iget-object v0, p0, Lcom/igrs/igrsota/VersionHelper$1;->val$versionBack:Lcom/igrs/igrsota/VersionHelper$VersionBack;

    if-eqz v0, :cond_0

    .line 109
    iget-object v1, p0, Lcom/igrs/igrsota/VersionHelper$1;->val$context:Landroid/app/Activity;

    sget v2, Lcom/igrs/igrsota/R$string;->check_version_timeout:I

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-interface {v0, v2, v1}, Lcom/igrs/igrsota/VersionHelper$VersionBack;->versionCallback(ILjava/lang/String;)V

    :cond_0
    return-void
.end method
