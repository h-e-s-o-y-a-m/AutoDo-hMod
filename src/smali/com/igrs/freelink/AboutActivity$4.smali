.class Lcom/igrs/freelink/AboutActivity$4;
.super Ljava/lang/Object;
.source "AboutActivity.java"

# interfaces
.implements Lcom/igrs/igrsota/VersionHelper$VersionBack;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/freelink/AboutActivity;->update()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/freelink/AboutActivity;


# direct methods
.method constructor <init>(Lcom/igrs/freelink/AboutActivity;)V
    .locals 0

    .line 179
    iput-object p1, p0, Lcom/igrs/freelink/AboutActivity$4;->this$0:Lcom/igrs/freelink/AboutActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public downloadComplete(Landroid/net/Uri;)V
    .locals 2

    .line 192
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "downloadComplete uri= "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "versionCallback"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public versionCallback(ILjava/lang/String;)V
    .locals 2

    .line 182
    iget-object v0, p0, Lcom/igrs/freelink/AboutActivity$4;->this$0:Lcom/igrs/freelink/AboutActivity;

    invoke-static {v0}, Lcom/igrs/freelink/AboutActivity;->access$000(Lcom/igrs/freelink/AboutActivity;)Lcom/igrs/dialog/LoadingDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/dialog/LoadingDialog;->dismiss()V

    .line 183
    iget-object v0, p0, Lcom/igrs/freelink/AboutActivity$4;->this$0:Lcom/igrs/freelink/AboutActivity;

    invoke-static {v0}, Lcom/igrs/freelink/AboutActivity;->access$100(Lcom/igrs/freelink/AboutActivity;)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 184
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " code= "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " msg= "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "versionCallback"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p1, :cond_0

    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 186
    :cond_0
    invoke-static {}, Lcom/igrs/freelink/util/IgrsToast;->getInstance()Lcom/igrs/freelink/util/IgrsToast;

    move-result-object p1

    iget-object v0, p0, Lcom/igrs/freelink/AboutActivity$4;->this$0:Lcom/igrs/freelink/AboutActivity;

    invoke-virtual {v0}, Lcom/igrs/freelink/AboutActivity;->getApplication()Landroid/app/Application;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, "..."

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/16 v1, 0xbb8

    invoke-virtual {p1, v0, p2, v1}, Lcom/igrs/freelink/util/IgrsToast;->showToast(Landroid/app/Application;Ljava/lang/String;I)V

    :cond_1
    return-void
.end method
