.class Lcom/igrs/freelink/view/StateView$3;
.super Ljava/lang/Object;
.source "StateView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/freelink/view/StateView;->checkState()Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/freelink/view/StateView;


# direct methods
.method constructor <init>(Lcom/igrs/freelink/view/StateView;)V
    .locals 0

    .line 201
    iput-object p1, p0, Lcom/igrs/freelink/view/StateView$3;->this$0:Lcom/igrs/freelink/view/StateView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 204
    iget-object p1, p0, Lcom/igrs/freelink/view/StateView$3;->this$0:Lcom/igrs/freelink/view/StateView;

    invoke-static {p1}, Lcom/igrs/freelink/view/StateView;->access$000(Lcom/igrs/freelink/view/StateView;)Landroid/content/Context;

    move-result-object p1

    check-cast p1, Landroid/app/Activity;

    const-string v0, "android.permission.ACCESS_FINE_LOCATION"

    invoke-static {p1, v0}, Landroidx/core/app/ActivityCompat;->shouldShowRequestPermissionRationale(Landroid/app/Activity;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 205
    iget-object p1, p0, Lcom/igrs/freelink/view/StateView$3;->this$0:Lcom/igrs/freelink/view/StateView;

    invoke-static {p1}, Lcom/igrs/freelink/view/StateView;->access$000(Lcom/igrs/freelink/view/StateView;)Landroid/content/Context;

    move-result-object p1

    check-cast p1, Landroid/app/Activity;

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x3e9

    invoke-static {p1, v0, v1}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    goto :goto_0

    .line 207
    :cond_0
    invoke-static {}, Lcom/igrs/freelink/util/IgrsToast;->getInstance()Lcom/igrs/freelink/util/IgrsToast;

    move-result-object p1

    iget-object v0, p0, Lcom/igrs/freelink/view/StateView$3;->this$0:Lcom/igrs/freelink/view/StateView;

    invoke-static {v0}, Lcom/igrs/freelink/view/StateView;->access$000(Lcom/igrs/freelink/view/StateView;)Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0f0046

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/igrs/freelink/util/IgrsToast;->showToast(Ljava/lang/String;)V

    .line 208
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 209
    iget-object v0, p0, Lcom/igrs/freelink/view/StateView$3;->this$0:Lcom/igrs/freelink/view/StateView;

    invoke-static {v0}, Lcom/igrs/freelink/view/StateView;->access$000(Lcom/igrs/freelink/view/StateView;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "package"

    invoke-static {v2, v0, v1}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 210
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 212
    :try_start_0
    iget-object v0, p0, Lcom/igrs/freelink/view/StateView$3;->this$0:Lcom/igrs/freelink/view/StateView;

    invoke-static {v0}, Lcom/igrs/freelink/view/StateView;->access$000(Lcom/igrs/freelink/view/StateView;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 214
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method
