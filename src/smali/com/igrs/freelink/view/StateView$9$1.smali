.class Lcom/igrs/freelink/view/StateView$9$1;
.super Ljava/lang/Object;
.source "StateView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/freelink/view/StateView$9;->onChange(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/igrs/freelink/view/StateView$9;


# direct methods
.method constructor <init>(Lcom/igrs/freelink/view/StateView$9;)V
    .locals 0

    .line 338
    iput-object p1, p0, Lcom/igrs/freelink/view/StateView$9$1;->this$1:Lcom/igrs/freelink/view/StateView$9;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 341
    iget-object v0, p0, Lcom/igrs/freelink/view/StateView$9$1;->this$1:Lcom/igrs/freelink/view/StateView$9;

    iget-object v0, v0, Lcom/igrs/freelink/view/StateView$9;->this$0:Lcom/igrs/freelink/view/StateView;

    invoke-virtual {v0}, Lcom/igrs/freelink/view/StateView;->checkState()Z

    return-void
.end method
