.class Lcom/igrs/igrsota/util/HttpUtils$2;
.super Ljava/lang/Object;
.source "HttpUtils.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/igrsota/util/HttpUtils;->onSuccess(Lcom/igrs/igrsota/util/HttpUtils$HttpCallback;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/igrsota/util/HttpUtils;

.field final synthetic val$callback:Lcom/igrs/igrsota/util/HttpUtils$HttpCallback;

.field final synthetic val$data:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/igrs/igrsota/util/HttpUtils;Lcom/igrs/igrsota/util/HttpUtils$HttpCallback;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 143
    iput-object p1, p0, Lcom/igrs/igrsota/util/HttpUtils$2;->this$0:Lcom/igrs/igrsota/util/HttpUtils;

    iput-object p2, p0, Lcom/igrs/igrsota/util/HttpUtils$2;->val$callback:Lcom/igrs/igrsota/util/HttpUtils$HttpCallback;

    iput-object p3, p0, Lcom/igrs/igrsota/util/HttpUtils$2;->val$data:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 146
    iget-object v0, p0, Lcom/igrs/igrsota/util/HttpUtils$2;->val$callback:Lcom/igrs/igrsota/util/HttpUtils$HttpCallback;

    iget-object v1, p0, Lcom/igrs/igrsota/util/HttpUtils$2;->val$data:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/igrs/igrsota/util/HttpUtils$HttpCallback;->onSuccess(Ljava/lang/String;)V

    return-void
.end method
