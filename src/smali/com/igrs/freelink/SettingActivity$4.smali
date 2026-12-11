.class Lcom/igrs/freelink/SettingActivity$4;
.super Ljava/lang/Object;
.source "SettingActivity.java"

# interfaces
.implements Lcom/igrs/dialog/SetPwdDialog$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/freelink/SettingActivity;->showPwdDialog()V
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

    .line 214
    iput-object p1, p0, Lcom/igrs/freelink/SettingActivity$4;->this$0:Lcom/igrs/freelink/SettingActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel()V
    .locals 2

    .line 224
    iget-object v0, p0, Lcom/igrs/freelink/SettingActivity$4;->this$0:Lcom/igrs/freelink/SettingActivity;

    invoke-static {v0}, Lcom/igrs/freelink/SettingActivity;->access$300(Lcom/igrs/freelink/SettingActivity;)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    return-void
.end method

.method public onSure()V
    .locals 3

    .line 217
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/igrs/util/ConfigUtil;->setAutoUnlock(Z)V

    .line 218
    iget-object v0, p0, Lcom/igrs/freelink/SettingActivity$4;->this$0:Lcom/igrs/freelink/SettingActivity;

    invoke-static {v0}, Lcom/igrs/freelink/SettingActivity;->access$300(Lcom/igrs/freelink/SettingActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 219
    iget-object v0, p0, Lcom/igrs/freelink/SettingActivity$4;->this$0:Lcom/igrs/freelink/SettingActivity;

    invoke-static {v0}, Lcom/igrs/freelink/SettingActivity;->access$300(Lcom/igrs/freelink/SettingActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/freelink/SettingActivity$4;->this$0:Lcom/igrs/freelink/SettingActivity;

    const v2, 0x7f0f0127

    invoke-virtual {v1, v2}, Lcom/igrs/freelink/SettingActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
