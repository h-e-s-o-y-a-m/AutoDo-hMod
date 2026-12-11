.class Lcom/igrs/freelink/util/HttpUtils$1;
.super Ljava/lang/Object;
.source "HttpUtils.java"

# interfaces
.implements Lokhttp3/Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/freelink/util/HttpUtils;->postJson(Ljava/lang/String;Ljava/lang/String;Lcom/igrs/freelink/util/HttpUtils$HttpCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/freelink/util/HttpUtils;

.field final synthetic val$callback:Lcom/igrs/freelink/util/HttpUtils$HttpCallback;

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/igrs/freelink/util/HttpUtils;Ljava/lang/String;Lcom/igrs/freelink/util/HttpUtils$HttpCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 160
    iput-object p1, p0, Lcom/igrs/freelink/util/HttpUtils$1;->this$0:Lcom/igrs/freelink/util/HttpUtils;

    iput-object p2, p0, Lcom/igrs/freelink/util/HttpUtils$1;->val$url:Ljava/lang/String;

    iput-object p3, p0, Lcom/igrs/freelink/util/HttpUtils$1;->val$callback:Lcom/igrs/freelink/util/HttpUtils$HttpCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Lokhttp3/Call;Ljava/io/IOException;)V
    .locals 2

    .line 164
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "http\u8bbf\u95ee\u5931\u8d25 onFailure\uff1ahttps://dp.igrsservice.com:8443/igrsapp/android/"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/igrs/freelink/util/HttpUtils$1;->val$url:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\n\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->http(Ljava/lang/String;)V

    .line 165
    iget-object p1, p0, Lcom/igrs/freelink/util/HttpUtils$1;->this$0:Lcom/igrs/freelink/util/HttpUtils;

    iget-object v0, p0, Lcom/igrs/freelink/util/HttpUtils$1;->val$callback:Lcom/igrs/freelink/util/HttpUtils$HttpCallback;

    invoke-virtual {p2}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lcom/igrs/freelink/util/HttpUtils;->access$000(Lcom/igrs/freelink/util/HttpUtils;Lcom/igrs/freelink/util/HttpUtils$HttpCallback;Ljava/lang/String;)V

    .line 166
    invoke-virtual {p2}, Ljava/io/IOException;->printStackTrace()V

    return-void
.end method

.method public onResponse(Lokhttp3/Call;Lokhttp3/Response;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 171
    invoke-virtual {p2}, Lokhttp3/Response;->isSuccessful()Z

    move-result p1

    const-string v0, "\n\n"

    if-eqz p1, :cond_1

    .line 172
    invoke-virtual {p2}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object p1

    .line 173
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "http\u8bbf\u95ee\u6210\u529f\uff1a"

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, "  <1>"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v1, p0, Lcom/igrs/freelink/util/HttpUtils$1;->val$url:Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/igrs/common/L;->http(Ljava/lang/String;)V

    .line 176
    :try_start_0
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v0, "ntspheader"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    const-string v0, "code"

    .line 177
    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/16 v0, 0x130

    if-ne p2, v0, :cond_0

    return-void

    :catch_0
    move-exception p2

    .line 182
    invoke-virtual {p2}, Ljava/lang/Exception;->printStackTrace()V

    .line 184
    :cond_0
    iget-object p2, p0, Lcom/igrs/freelink/util/HttpUtils$1;->this$0:Lcom/igrs/freelink/util/HttpUtils;

    iget-object v0, p0, Lcom/igrs/freelink/util/HttpUtils$1;->val$callback:Lcom/igrs/freelink/util/HttpUtils$HttpCallback;

    invoke-static {p2, v0, p1}, Lcom/igrs/freelink/util/HttpUtils;->access$100(Lcom/igrs/freelink/util/HttpUtils;Lcom/igrs/freelink/util/HttpUtils$HttpCallback;Ljava/lang/String;)V

    goto :goto_0

    .line 186
    :cond_1
    invoke-virtual {p2}, Lokhttp3/Response;->message()Ljava/lang/String;

    move-result-object p1

    .line 187
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "http\u8bbf\u95ee\u5931\u8d25\uff1a"

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/igrs/common/L;->http(Ljava/lang/String;)V

    .line 188
    iget-object p2, p0, Lcom/igrs/freelink/util/HttpUtils$1;->this$0:Lcom/igrs/freelink/util/HttpUtils;

    iget-object v0, p0, Lcom/igrs/freelink/util/HttpUtils$1;->val$callback:Lcom/igrs/freelink/util/HttpUtils$HttpCallback;

    invoke-static {p2, v0, p1}, Lcom/igrs/freelink/util/HttpUtils;->access$000(Lcom/igrs/freelink/util/HttpUtils;Lcom/igrs/freelink/util/HttpUtils$HttpCallback;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
