.class Lcom/igrs/freelink/fragment/HomeFragment$11$1;
.super Ljava/lang/Object;
.source "HomeFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/freelink/fragment/HomeFragment$11;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/igrs/freelink/fragment/HomeFragment$11;

.field final synthetic val$alertDialog:Lcom/igrs/dialog/AlertDialog;


# direct methods
.method constructor <init>(Lcom/igrs/freelink/fragment/HomeFragment$11;Lcom/igrs/dialog/AlertDialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 735
    iput-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment$11$1;->this$1:Lcom/igrs/freelink/fragment/HomeFragment$11;

    iput-object p2, p0, Lcom/igrs/freelink/fragment/HomeFragment$11$1;->val$alertDialog:Lcom/igrs/dialog/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 738
    iget-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment$11$1;->val$alertDialog:Lcom/igrs/dialog/AlertDialog;

    invoke-virtual {p1}, Lcom/igrs/dialog/AlertDialog;->dismiss()V

    return-void
.end method
