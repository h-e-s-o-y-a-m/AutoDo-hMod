.class Lcom/igrs/freelink/LauncherActivity$2;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/freelink/LauncherActivity;->toMain()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/freelink/LauncherActivity;


# direct methods
.method constructor <init>(Lcom/igrs/freelink/LauncherActivity;)V
    .locals 0

    .line 220
    iput-object p1, p0, Lcom/igrs/freelink/LauncherActivity$2;->this$0:Lcom/igrs/freelink/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 223
    iget-object p1, p0, Lcom/igrs/freelink/LauncherActivity$2;->this$0:Lcom/igrs/freelink/LauncherActivity;

    invoke-static {p1}, Lcom/igrs/freelink/LauncherActivity;->access$200(Lcom/igrs/freelink/LauncherActivity;)Lcom/igrs/dialog/AlertDialog;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/dialog/AlertDialog;->dismiss()V

    .line 224
    iget-object p1, p0, Lcom/igrs/freelink/LauncherActivity$2;->this$0:Lcom/igrs/freelink/LauncherActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/igrs/freelink/LauncherActivity;->access$202(Lcom/igrs/freelink/LauncherActivity;Lcom/igrs/dialog/AlertDialog;)Lcom/igrs/dialog/AlertDialog;

    .line 225
    new-instance p1, Landroid/content/Intent;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "package:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/igrs/freelink/LauncherActivity$2;->this$0:Lcom/igrs/freelink/LauncherActivity;

    invoke-virtual {v1}, Lcom/igrs/freelink/LauncherActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const-string v1, "android.settings.action.MANAGE_OVERLAY_PERMISSION"

    invoke-direct {p1, v1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 226
    iget-object v0, p0, Lcom/igrs/freelink/LauncherActivity$2;->this$0:Lcom/igrs/freelink/LauncherActivity;

    iget v1, v0, Lcom/igrs/freelink/LauncherActivity;->REQUEST_OVERLAY_PERMISSION:I

    invoke-virtual {v0, p1, v1}, Lcom/igrs/freelink/LauncherActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method
