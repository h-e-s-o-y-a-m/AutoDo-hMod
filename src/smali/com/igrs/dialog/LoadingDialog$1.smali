.class Lcom/igrs/dialog/LoadingDialog$1;
.super Ljava/lang/Object;
.source "LoadingDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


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

    .line 82
    iput-object p1, p0, Lcom/igrs/dialog/LoadingDialog$1;->this$0:Lcom/igrs/dialog/LoadingDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 1

    .line 85
    iget-object v0, p0, Lcom/igrs/dialog/LoadingDialog$1;->this$0:Lcom/igrs/dialog/LoadingDialog;

    iget-object v0, v0, Lcom/igrs/dialog/LoadingDialog;->onCancelListener:Landroid/content/DialogInterface$OnCancelListener;

    if-eqz v0, :cond_0

    .line 86
    iget-object v0, p0, Lcom/igrs/dialog/LoadingDialog$1;->this$0:Lcom/igrs/dialog/LoadingDialog;

    iget-object v0, v0, Lcom/igrs/dialog/LoadingDialog;->onCancelListener:Landroid/content/DialogInterface$OnCancelListener;

    invoke-interface {v0, p1}, Landroid/content/DialogInterface$OnCancelListener;->onCancel(Landroid/content/DialogInterface;)V

    :cond_0
    return-void
.end method
