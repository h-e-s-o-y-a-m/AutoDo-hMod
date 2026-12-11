.class Lcom/igrs/dialog/SetFinishDialog$1;
.super Ljava/lang/Object;
.source "SetFinishDialog.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/dialog/SetFinishDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/dialog/SetFinishDialog;


# direct methods
.method constructor <init>(Lcom/igrs/dialog/SetFinishDialog;)V
    .locals 0

    .line 53
    iput-object p1, p0, Lcom/igrs/dialog/SetFinishDialog$1;->this$0:Lcom/igrs/dialog/SetFinishDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 1

    .line 56
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 57
    iget-object p1, p0, Lcom/igrs/dialog/SetFinishDialog$1;->this$0:Lcom/igrs/dialog/SetFinishDialog;

    invoke-static {p1}, Lcom/igrs/dialog/SetFinishDialog;->access$000(Lcom/igrs/dialog/SetFinishDialog;)Landroid/os/Handler;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeMessages(I)V

    .line 58
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result p1

    invoke-static {p1}, Landroid/os/Process;->killProcess(I)V

    .line 59
    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    :cond_0
    return v0
.end method
