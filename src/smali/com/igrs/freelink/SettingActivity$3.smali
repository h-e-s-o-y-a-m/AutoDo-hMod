.class Lcom/igrs/freelink/SettingActivity$3;
.super Ljava/lang/Object;
.source "SettingActivity.java"

# interfaces
.implements Lcom/igrs/dialog/SetControlTypeDialog$OnClickListener;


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

    .line 98
    iput-object p1, p0, Lcom/igrs/freelink/SettingActivity$3;->this$0:Lcom/igrs/freelink/SettingActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel()V
    .locals 0

    return-void
.end method

.method public onSure(Ljava/lang/String;)V
    .locals 1

    .line 101
    iget-object v0, p0, Lcom/igrs/freelink/SettingActivity$3;->this$0:Lcom/igrs/freelink/SettingActivity;

    invoke-static {v0}, Lcom/igrs/freelink/SettingActivity;->access$200(Lcom/igrs/freelink/SettingActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
