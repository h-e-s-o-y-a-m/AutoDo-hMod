.class Lcom/igrs/dialog/LoadingDialog$2;
.super Ljava/lang/Object;
.source "LoadingDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/dialog/LoadingDialog;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/dialog/LoadingDialog;


# direct methods
.method constructor <init>(Lcom/igrs/dialog/LoadingDialog;)V
    .locals 0

    .line 90
    iput-object p1, p0, Lcom/igrs/dialog/LoadingDialog$2;->this$0:Lcom/igrs/dialog/LoadingDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 1

    .line 93
    iget-object v0, p0, Lcom/igrs/dialog/LoadingDialog$2;->this$0:Lcom/igrs/dialog/LoadingDialog;

    iget-object v0, v0, Lcom/igrs/dialog/LoadingDialog;->onDismissListener:Landroid/content/DialogInterface$OnDismissListener;

    if-eqz v0, :cond_0

    .line 94
    iget-object v0, p0, Lcom/igrs/dialog/LoadingDialog$2;->this$0:Lcom/igrs/dialog/LoadingDialog;

    iget-object v0, v0, Lcom/igrs/dialog/LoadingDialog;->onDismissListener:Landroid/content/DialogInterface$OnDismissListener;

    invoke-interface {v0, p1}, Landroid/content/DialogInterface$OnDismissListener;->onDismiss(Landroid/content/DialogInterface;)V

    .line 96
    :cond_0
    iget-object p1, p0, Lcom/igrs/dialog/LoadingDialog$2;->this$0:Lcom/igrs/dialog/LoadingDialog;

    invoke-static {p1}, Lcom/igrs/dialog/LoadingDialog;->access$000(Lcom/igrs/dialog/LoadingDialog;)Landroid/view/animation/AnimationSet;

    move-result-object p1

    if-eqz p1, :cond_1

    const-string p1, "dismiss-----------animset----------->"

    .line 97
    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 98
    iget-object p1, p0, Lcom/igrs/dialog/LoadingDialog$2;->this$0:Lcom/igrs/dialog/LoadingDialog;

    invoke-static {p1}, Lcom/igrs/dialog/LoadingDialog;->access$000(Lcom/igrs/dialog/LoadingDialog;)Landroid/view/animation/AnimationSet;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/animation/AnimationSet;->cancel()V

    :cond_1
    return-void
.end method
