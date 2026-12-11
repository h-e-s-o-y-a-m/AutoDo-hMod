.class Lcom/igrs/freelink/util/HttpUtils$4;
.super Ljava/lang/Object;
.source "HttpUtils.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/freelink/util/HttpUtils;->onSuccess(Lcom/igrs/freelink/util/HttpUtils$HttpCallback;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/freelink/util/HttpUtils;

.field final synthetic val$callback:Lcom/igrs/freelink/util/HttpUtils$HttpCallback;

.field final synthetic val$data:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/igrs/freelink/util/HttpUtils;Lcom/igrs/freelink/util/HttpUtils$HttpCallback;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 320
    iput-object p1, p0, Lcom/igrs/freelink/util/HttpUtils$4;->this$0:Lcom/igrs/freelink/util/HttpUtils;

    iput-object p2, p0, Lcom/igrs/freelink/util/HttpUtils$4;->val$callback:Lcom/igrs/freelink/util/HttpUtils$HttpCallback;

    iput-object p3, p0, Lcom/igrs/freelink/util/HttpUtils$4;->val$data:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 323
    iget-object v0, p0, Lcom/igrs/freelink/util/HttpUtils$4;->val$callback:Lcom/igrs/freelink/util/HttpUtils$HttpCallback;

    iget-object v1, p0, Lcom/igrs/freelink/util/HttpUtils$4;->val$data:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/igrs/freelink/util/HttpUtils$HttpCallback;->onSuccess(Ljava/lang/String;)V

    return-void
.end method
