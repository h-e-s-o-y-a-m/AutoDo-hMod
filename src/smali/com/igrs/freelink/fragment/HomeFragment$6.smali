.class Lcom/igrs/freelink/fragment/HomeFragment$6;
.super Ljava/lang/Object;
.source "HomeFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/freelink/fragment/HomeFragment;->checkState()Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/freelink/fragment/HomeFragment;

.field final synthetic val$isCheck:Z


# direct methods
.method constructor <init>(Lcom/igrs/freelink/fragment/HomeFragment;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 534
    iput-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment$6;->this$0:Lcom/igrs/freelink/fragment/HomeFragment;

    iput-boolean p2, p0, Lcom/igrs/freelink/fragment/HomeFragment$6;->val$isCheck:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .line 537
    iget-boolean p1, p0, Lcom/igrs/freelink/fragment/HomeFragment$6;->val$isCheck:Z

    const/4 v0, 0x0

    const-string v1, "package"

    const-string v2, "android.settings.APPLICATION_DETAILS_SETTINGS"

    const v3, 0x7f0f0046

    if-nez p1, :cond_0

    .line 538
    iget-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment$6;->this$0:Lcom/igrs/freelink/fragment/HomeFragment;

    const/4 v4, 0x1

    invoke-static {p1, v4}, Lcom/igrs/freelink/fragment/HomeFragment;->access$600(Lcom/igrs/freelink/fragment/HomeFragment;Z)Z

    move-result p1

    if-nez p1, :cond_1

    .line 540
    invoke-static {}, Lcom/igrs/freelink/util/IgrsToast;->getInstance()Lcom/igrs/freelink/util/IgrsToast;

    move-result-object p1

    iget-object v4, p0, Lcom/igrs/freelink/fragment/HomeFragment$6;->this$0:Lcom/igrs/freelink/fragment/HomeFragment;

    invoke-virtual {v4}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroidx/fragment/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Lcom/igrs/freelink/util/IgrsToast;->showToast(Ljava/lang/String;)V

    .line 541
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 542
    iget-object v2, p0, Lcom/igrs/freelink/fragment/HomeFragment$6;->this$0:Lcom/igrs/freelink/fragment/HomeFragment;

    invoke-virtual {v2}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/fragment/app/FragmentActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 543
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 545
    :try_start_0
    iget-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment$6;->this$0:Lcom/igrs/freelink/fragment/HomeFragment;

    invoke-virtual {v0}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroidx/fragment/app/FragmentActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 547
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0

    .line 552
    :cond_0
    invoke-static {}, Lcom/igrs/freelink/util/IgrsToast;->getInstance()Lcom/igrs/freelink/util/IgrsToast;

    move-result-object p1

    iget-object v4, p0, Lcom/igrs/freelink/fragment/HomeFragment$6;->this$0:Lcom/igrs/freelink/fragment/HomeFragment;

    invoke-virtual {v4}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroidx/fragment/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Lcom/igrs/freelink/util/IgrsToast;->showToast(Ljava/lang/String;)V

    .line 553
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 554
    iget-object v2, p0, Lcom/igrs/freelink/fragment/HomeFragment$6;->this$0:Lcom/igrs/freelink/fragment/HomeFragment;

    invoke-virtual {v2}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/fragment/app/FragmentActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 555
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 557
    :try_start_1
    iget-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment$6;->this$0:Lcom/igrs/freelink/fragment/HomeFragment;

    invoke-virtual {v0}, Lcom/igrs/freelink/fragment/HomeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroidx/fragment/app/FragmentActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    move-exception p1

    .line 559
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    :goto_0
    return-void
.end method
