.class Lcom/igrs/freelink/SettingActivity$2;
.super Ljava/lang/Object;
.source "SettingActivity.java"

# interfaces
.implements Lcom/igrs/dialog/SetNetworkConnectDialog$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/freelink/SettingActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/freelink/SettingActivity;


# direct methods
.method constructor <init>(Lcom/igrs/freelink/SettingActivity;)V
    .locals 0

    .line 85
    iput-object p1, p0, Lcom/igrs/freelink/SettingActivity$2;->this$0:Lcom/igrs/freelink/SettingActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel()V
    .locals 0

    return-void
.end method

.method public onSure(Z)V
    .locals 2

    .line 88
    iget-object v0, p0, Lcom/igrs/freelink/SettingActivity$2;->this$0:Lcom/igrs/freelink/SettingActivity;

    invoke-static {v0}, Lcom/igrs/freelink/SettingActivity;->access$000(Lcom/igrs/freelink/SettingActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/igrs/freelink/SettingActivity$2;->this$0:Lcom/igrs/freelink/SettingActivity;

    const v1, 0x7f0f00fe

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/igrs/freelink/SettingActivity$2;->this$0:Lcom/igrs/freelink/SettingActivity;

    const v1, 0x7f0f012a

    :goto_0
    invoke-virtual {p1, v1}, Lcom/igrs/freelink/SettingActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 89
    invoke-static {}, Lcom/igrs/p2p/P2pManager;->getInstance()Lcom/igrs/p2p/P2pManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/p2p/P2pManager;->disconnect()V

    .line 90
    iget-object p1, p0, Lcom/igrs/freelink/SettingActivity$2;->this$0:Lcom/igrs/freelink/SettingActivity;

    invoke-static {p1}, Lcom/igrs/freelink/SettingActivity;->access$100(Lcom/igrs/freelink/SettingActivity;)Lcom/igrs/dialog/SetFinishDialog;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/dialog/SetFinishDialog;->show()V

    return-void
.end method
