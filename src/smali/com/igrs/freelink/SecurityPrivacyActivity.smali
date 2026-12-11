.class public Lcom/igrs/freelink/SecurityPrivacyActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "SecurityPrivacyActivity.java"


# instance fields
.field private isCheck:Z

.field private ivCheck:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method


# virtual methods
.method public onAbsentReminder(Landroid/view/View;)V
    .locals 1

    .line 27
    iget-boolean p1, p0, Lcom/igrs/freelink/SecurityPrivacyActivity;->isCheck:Z

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Lcom/igrs/freelink/SecurityPrivacyActivity;->isCheck:Z

    .line 28
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object p1

    iget-boolean v0, p0, Lcom/igrs/freelink/SecurityPrivacyActivity;->isCheck:Z

    invoke-virtual {p1, v0}, Lcom/igrs/util/ConfigUtil;->setIsSecurityPrivacy(Z)V

    .line 29
    iget-object p1, p0, Lcom/igrs/freelink/SecurityPrivacyActivity;->ivCheck:Landroid/widget/ImageView;

    iget-boolean v0, p0, Lcom/igrs/freelink/SecurityPrivacyActivity;->isCheck:Z

    if-eqz v0, :cond_0

    const v0, 0x7f0700ae

    goto :goto_0

    :cond_0
    const v0, 0x7f0700ad

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 18
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 19
    invoke-static {p0}, Lcom/igrs/statusBar/StatusBarUtils;->setStatusTransparent_b(Landroid/app/Activity;)V

    const p1, 0x7f0b0024

    .line 20
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/SecurityPrivacyActivity;->setContentView(I)V

    const p1, 0x7f0800e8

    .line 21
    invoke-virtual {p0, p1}, Lcom/igrs/freelink/SecurityPrivacyActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/igrs/freelink/SecurityPrivacyActivity;->ivCheck:Landroid/widget/ImageView;

    return-void
.end method

.method public onISee(Landroid/view/View;)V
    .locals 1

    .line 33
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/igrs/util/ConfigUtil;->setISee(Z)V

    .line 34
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/igrs/freelink/MainActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lcom/igrs/freelink/SecurityPrivacyActivity;->startActivity(Landroid/content/Intent;)V

    .line 35
    invoke-virtual {p0}, Lcom/igrs/freelink/SecurityPrivacyActivity;->finish()V

    return-void
.end method
