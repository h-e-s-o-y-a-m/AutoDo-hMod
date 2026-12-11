.class Lcom/igrs/freelink/util/HttpUtils$2;
.super Ljava/lang/Object;
.source "HttpUtils.java"

# interfaces
.implements Lokhttp3/Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/freelink/util/HttpUtils;->post(Ljava/lang/String;Ljava/util/Map;Lcom/igrs/freelink/util/HttpUtils$HttpCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/freelink/util/HttpUtils;

.field final synthetic val$callback:Lcom/igrs/freelink/util/HttpUtils$HttpCallback;


# direct methods
.method constructor <init>(Lcom/igrs/freelink/util/HttpUtils;Lcom/igrs/freelink/util/HttpUtils$HttpCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 241
    iput-object p1, p0, Lcom/igrs/freelink/util/HttpUtils$2;->this$0:Lcom/igrs/freelink/util/HttpUtils;

    iput-object p2, p0, Lcom/igrs/freelink/util/HttpUtils$2;->val$callback:Lcom/igrs/freelink/util/HttpUtils$HttpCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Lokhttp3/Call;Ljava/io/IOException;)V
    .locals 2

    .line 245
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onFailure:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 246
    invoke-virtual {p2}, Ljava/io/IOException;->printStackTrace()V

    .line 247
    iget-object p1, p0, Lcom/igrs/freelink/util/HttpUtils$2;->this$0:Lcom/igrs/freelink/util/HttpUtils;

    iget-object v0, p0, Lcom/igrs/freelink/util/HttpUtils$2;->val$callback:Lcom/igrs/freelink/util/HttpUtils$HttpCallback;

    invoke-virtual {p2}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, v0, p2}, Lcom/igrs/freelink/util/HttpUtils;->access$000(Lcom/igrs/freelink/util/HttpUtils;Lcom/igrs/freelink/util/HttpUtils$HttpCallback;Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Lokhttp3/Call;Lokhttp3/Response;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 252
    invoke-virtual {p2}, Lokhttp3/Response;->isSuccessful()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 253
    invoke-virtual {p2}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object p1

    .line 254
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "onResponse:"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/igrs/common/L;->http(Ljava/lang/String;)V

    .line 255
    iget-object p2, p0, Lcom/igrs/freelink/util/HttpUtils$2;->this$0:Lcom/igrs/freelink/util/HttpUtils;

    iget-object v0, p0, Lcom/igrs/freelink/util/HttpUtils$2;->val$callback:Lcom/igrs/freelink/util/HttpUtils$HttpCallback;

    invoke-static {p2, v0, p1}, Lcom/igrs/freelink/util/HttpUtils;->access$100(Lcom/igrs/freelink/util/HttpUtils;Lcom/igrs/freelink/util/HttpUtils$HttpCallback;Ljava/lang/String;)V

    goto :goto_0

    .line 257
    :cond_0
    iget-object p1, p0, Lcom/igrs/freelink/util/HttpUtils$2;->this$0:Lcom/igrs/freelink/util/HttpUtils;

    iget-object v0, p0, Lcom/igrs/freelink/util/HttpUtils$2;->val$callback:Lcom/igrs/freelink/util/HttpUtils$HttpCallback;

    invoke-virtual {p2}, Lokhttp3/Response;->message()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, v0, p2}, Lcom/igrs/freelink/util/HttpUtils;->access$000(Lcom/igrs/freelink/util/HttpUtils;Lcom/igrs/freelink/util/HttpUtils$HttpCallback;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
