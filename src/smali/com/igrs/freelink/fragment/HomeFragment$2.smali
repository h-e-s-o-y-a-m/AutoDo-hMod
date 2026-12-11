.class Lcom/igrs/freelink/fragment/HomeFragment$2;
.super Ljava/lang/Object;
.source "HomeFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/freelink/fragment/HomeFragment;->showApInfo()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/freelink/fragment/HomeFragment;


# direct methods
.method constructor <init>(Lcom/igrs/freelink/fragment/HomeFragment;)V
    .locals 0

    .line 414
    iput-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment$2;->this$0:Lcom/igrs/freelink/fragment/HomeFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 417
    iget-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment$2;->this$0:Lcom/igrs/freelink/fragment/HomeFragment;

    invoke-static {p1}, Lcom/igrs/freelink/fragment/HomeFragment;->access$100(Lcom/igrs/freelink/fragment/HomeFragment;)Lcom/igrs/dialog/AlertDialog;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/dialog/AlertDialog;->dismiss()V

    .line 418
    iget-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment$2;->this$0:Lcom/igrs/freelink/fragment/HomeFragment;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/igrs/freelink/fragment/HomeFragment;->access$102(Lcom/igrs/freelink/fragment/HomeFragment;Lcom/igrs/dialog/AlertDialog;)Lcom/igrs/dialog/AlertDialog;

    return-void
.end method
