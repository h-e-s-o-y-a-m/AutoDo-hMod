.class Lcom/igrs/freelink/fragment/HomeFragment$13$1;
.super Ljava/lang/Object;
.source "HomeFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/freelink/fragment/HomeFragment$13;->onChange(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/igrs/freelink/fragment/HomeFragment$13;

.field final synthetic val$enabled:Z


# direct methods
.method constructor <init>(Lcom/igrs/freelink/fragment/HomeFragment$13;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 828
    iput-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment$13$1;->this$1:Lcom/igrs/freelink/fragment/HomeFragment$13;

    iput-boolean p2, p0, Lcom/igrs/freelink/fragment/HomeFragment$13$1;->val$enabled:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 831
    iget-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment$13$1;->this$1:Lcom/igrs/freelink/fragment/HomeFragment$13;

    iget-object v0, v0, Lcom/igrs/freelink/fragment/HomeFragment$13;->this$0:Lcom/igrs/freelink/fragment/HomeFragment;

    invoke-virtual {v0}, Lcom/igrs/freelink/fragment/HomeFragment;->checkState()Z

    .line 832
    iget-boolean v0, p0, Lcom/igrs/freelink/fragment/HomeFragment$13$1;->val$enabled:Z

    if-eqz v0, :cond_0

    .line 833
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v1, Lcom/igrs/freelink/event/DeviceListEvent;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/String;

    const/16 v3, 0x2710

    invoke-direct {v1, v3, v2}, Lcom/igrs/freelink/event/DeviceListEvent;-><init>(I[Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->postSticky(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method
