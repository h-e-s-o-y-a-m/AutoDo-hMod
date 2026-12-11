.class Lcom/igrs/freelink/util/HttpUtils$3;
.super Ljava/lang/Object;
.source "HttpUtils.java"

# interfaces
.implements Lokhttp3/Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/freelink/util/HttpUtils;->get(Ljava/lang/String;Lcom/igrs/freelink/util/HttpUtils$HttpCallback;)V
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

    .line 289
    iput-object p1, p0, Lcom/igrs/freelink/util/HttpUtils$3;->this$0:Lcom/igrs/freelink/util/HttpUtils;

    iput-object p2, p0, Lcom/igrs/freelink/util/HttpUtils$3;->val$callback:Lcom/igrs/freelink/util/HttpUtils$HttpCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Lokhttp3/Call;Ljava/io/IOException;)V
    .locals 2

    .line 294
    iget-object p1, p0, Lcom/igrs/freelink/util/HttpUtils$3;->this$0:Lcom/igrs/freelink/util/HttpUtils;

    iget-object v0, p0, Lcom/igrs/freelink/util/HttpUtils$3;->val$callback:Lcom/igrs/freelink/util/HttpUtils$HttpCallback;

    invoke-virtual {p2}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lcom/igrs/freelink/util/HttpUtils;->access$000(Lcom/igrs/freelink/util/HttpUtils;Lcom/igrs/freelink/util/HttpUtils$HttpCallback;Ljava/lang/String;)V

    .line 295
    invoke-virtual {p2}, Ljava/io/IOException;->printStackTrace()V

    return-void
.end method

.method public onResponse(Lokhttp3/Call;Lokhttp3/Response;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 300
    invoke-virtual {p2}, Lokhttp3/Response;->isSuccessful()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 301
    iget-object p1, p0, Lcom/igrs/freelink/util/HttpUtils$3;->this$0:Lcom/igrs/freelink/util/HttpUtils;

    iget-object v0, p0, Lcom/igrs/freelink/util/HttpUtils$3;->val$callback:Lcom/igrs/freelink/util/HttpUtils$HttpCallback;

    invoke-virtual {p2}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p2

    invoke-virtual {p2}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, v0, p2}, Lcom/igrs/freelink/util/HttpUtils;->access$100(Lcom/igrs/freelink/util/HttpUtils;Lcom/igrs/freelink/util/HttpUtils$HttpCallback;Ljava/lang/String;)V

    goto :goto_0

    .line 303
    :cond_0
    iget-object p1, p0, Lcom/igrs/freelink/util/HttpUtils$3;->this$0:Lcom/igrs/freelink/util/HttpUtils;

    iget-object v0, p0, Lcom/igrs/freelink/util/HttpUtils$3;->val$callback:Lcom/igrs/freelink/util/HttpUtils$HttpCallback;

    invoke-virtual {p2}, Lokhttp3/Response;->message()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, v0, p2}, Lcom/igrs/freelink/util/HttpUtils;->access$000(Lcom/igrs/freelink/util/HttpUtils;Lcom/igrs/freelink/util/HttpUtils$HttpCallback;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
