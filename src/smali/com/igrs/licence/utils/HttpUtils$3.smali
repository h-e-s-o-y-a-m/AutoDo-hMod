.class Lcom/igrs/licence/utils/HttpUtils$3;
.super Ljava/lang/Object;
.source "HttpUtils.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/licence/utils/HttpUtils;->onSuccess(Lcom/igrs/licence/utils/HttpUtils$HttpCallback;Lokhttp3/ResponseBody;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/licence/utils/HttpUtils;

.field final synthetic val$callback:Lcom/igrs/licence/utils/HttpUtils$HttpCallback;

.field final synthetic val$data:Lokhttp3/ResponseBody;


# direct methods
.method constructor <init>(Lcom/igrs/licence/utils/HttpUtils;Lcom/igrs/licence/utils/HttpUtils$HttpCallback;Lokhttp3/ResponseBody;)V
    .locals 0

    .line 189
    iput-object p1, p0, Lcom/igrs/licence/utils/HttpUtils$3;->this$0:Lcom/igrs/licence/utils/HttpUtils;

    iput-object p2, p0, Lcom/igrs/licence/utils/HttpUtils$3;->val$callback:Lcom/igrs/licence/utils/HttpUtils$HttpCallback;

    iput-object p3, p0, Lcom/igrs/licence/utils/HttpUtils$3;->val$data:Lokhttp3/ResponseBody;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 192
    iget-object v0, p0, Lcom/igrs/licence/utils/HttpUtils$3;->val$callback:Lcom/igrs/licence/utils/HttpUtils$HttpCallback;

    iget-object v1, p0, Lcom/igrs/licence/utils/HttpUtils$3;->val$data:Lokhttp3/ResponseBody;

    invoke-virtual {v0, v1}, Lcom/igrs/licence/utils/HttpUtils$HttpCallback;->onSuccess(Lokhttp3/ResponseBody;)V

    return-void
.end method
