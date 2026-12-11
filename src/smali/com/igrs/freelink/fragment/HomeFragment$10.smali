.class Lcom/igrs/freelink/fragment/HomeFragment$10;
.super Ljava/lang/Object;
.source "HomeFragment.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/freelink/fragment/HomeFragment;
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

    .line 690
    iput-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment$10;->this$0:Lcom/igrs/freelink/fragment/HomeFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 1

    .line 693
    iget-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment$10;->this$0:Lcom/igrs/freelink/fragment/HomeFragment;

    invoke-static {p1}, Lcom/igrs/freelink/fragment/HomeFragment;->access$800(Lcom/igrs/freelink/fragment/HomeFragment;)Lcom/igrs/freelink/databinding/FragmentHomeBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->btnState:Landroidx/appcompat/widget/AppCompatTextView;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/AppCompatTextView;->setEnabled(Z)V

    const/4 p1, 0x0

    return p1
.end method
