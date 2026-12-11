.class Lcom/igrs/freelink/fragment/CarFragment$1;
.super Ljava/lang/Object;
.source "CarFragment.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/freelink/fragment/CarFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/freelink/fragment/CarFragment;


# direct methods
.method constructor <init>(Lcom/igrs/freelink/fragment/CarFragment;)V
    .locals 0

    .line 91
    iput-object p1, p0, Lcom/igrs/freelink/fragment/CarFragment$1;->this$0:Lcom/igrs/freelink/fragment/CarFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 2

    .line 94
    iget v0, p1, Landroid/os/Message;->what:I

    if-nez v0, :cond_0

    .line 95
    invoke-static {}, Lcom/igrs/NettyClient;->getInstance()Lcom/igrs/NettyClient;

    move-result-object p1

    const-string v0, "{\"cmd\":0xf11}"

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/igrs/NettyClient;->sendSYSMessage([B)V

    goto :goto_0

    .line 96
    :cond_0
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    .line 97
    iget-object p1, p0, Lcom/igrs/freelink/fragment/CarFragment$1;->this$0:Lcom/igrs/freelink/fragment/CarFragment;

    invoke-static {p1}, Lcom/igrs/freelink/fragment/CarFragment;->access$000(Lcom/igrs/freelink/fragment/CarFragment;)Lcom/igrs/freelink/databinding/FragmentCarBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/igrs/freelink/databinding/FragmentCarBinding;->layoutRefresh:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setEnabled(Z)V

    .line 98
    iget-object p1, p0, Lcom/igrs/freelink/fragment/CarFragment$1;->this$0:Lcom/igrs/freelink/fragment/CarFragment;

    invoke-static {p1}, Lcom/igrs/freelink/fragment/CarFragment;->access$000(Lcom/igrs/freelink/fragment/CarFragment;)Lcom/igrs/freelink/databinding/FragmentCarBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/igrs/freelink/databinding/FragmentCarBinding;->layoutRefresh:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/igrs/freelink/fragment/CarFragment$1;->this$0:Lcom/igrs/freelink/fragment/CarFragment;

    invoke-virtual {v0}, Lcom/igrs/freelink/fragment/CarFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const v1, 0x7f070087

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentActivity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method
