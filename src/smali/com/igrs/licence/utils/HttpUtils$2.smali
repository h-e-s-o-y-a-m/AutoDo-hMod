.class Lcom/igrs/licence/utils/HttpUtils$2;
.super Ljava/lang/Object;
.source "HttpUtils.java"

# interfaces
.implements Lokhttp3/Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/licence/utils/HttpUtils;->postJson(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Lcom/igrs/licence/utils/HttpUtils$HttpCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/licence/utils/HttpUtils;

.field final synthetic val$callback:Lcom/igrs/licence/utils/HttpUtils$HttpCallback;


# direct methods
.method constructor <init>(Lcom/igrs/licence/utils/HttpUtils;Lcom/igrs/licence/utils/HttpUtils$HttpCallback;)V
    .locals 0

    .line 148
    iput-object p1, p0, Lcom/igrs/licence/utils/HttpUtils$2;->this$0:Lcom/igrs/licence/utils/HttpUtils;

    iput-object p2, p0, Lcom/igrs/licence/utils/HttpUtils$2;->val$callback:Lcom/igrs/licence/utils/HttpUtils$HttpCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Lokhttp3/Call;Ljava/io/IOException;)V
    .locals 2

    .line 152
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onFailure:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/licence/utils/LogUtil;->e(Ljava/lang/String;)V

    .line 153
    invoke-virtual {p2}, Ljava/io/IOException;->printStackTrace()V

    .line 154
    iget-object p1, p0, Lcom/igrs/licence/utils/HttpUtils$2;->this$0:Lcom/igrs/licence/utils/HttpUtils;

    iget-object v0, p0, Lcom/igrs/licence/utils/HttpUtils$2;->val$callback:Lcom/igrs/licence/utils/HttpUtils$HttpCallback;

    invoke-virtual {p2}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, v0, p2}, Lcom/igrs/licence/utils/HttpUtils;->access$000(Lcom/igrs/licence/utils/HttpUtils;Lcom/igrs/licence/utils/HttpUtils$HttpCallback;Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Lokhttp3/Call;Lokhttp3/Response;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 159
    invoke-virtual {p2}, Lokhttp3/Response;->isSuccessful()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 160
    invoke-virtual {p2}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p1

    .line 161
    iget-object p2, p0, Lcom/igrs/licence/utils/HttpUtils$2;->this$0:Lcom/igrs/licence/utils/HttpUtils;

    iget-object v0, p0, Lcom/igrs/licence/utils/HttpUtils$2;->val$callback:Lcom/igrs/licence/utils/HttpUtils$HttpCallback;

    invoke-static {p2, v0, p1}, Lcom/igrs/licence/utils/HttpUtils;->access$100(Lcom/igrs/licence/utils/HttpUtils;Lcom/igrs/licence/utils/HttpUtils$HttpCallback;Lokhttp3/ResponseBody;)V

    goto :goto_0

    .line 163
    :cond_0
    iget-object p1, p0, Lcom/igrs/licence/utils/HttpUtils$2;->this$0:Lcom/igrs/licence/utils/HttpUtils;

    iget-object v0, p0, Lcom/igrs/licence/utils/HttpUtils$2;->val$callback:Lcom/igrs/licence/utils/HttpUtils$HttpCallback;

    invoke-virtual {p2}, Lokhttp3/Response;->message()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, v0, p2}, Lcom/igrs/licence/utils/HttpUtils;->access$000(Lcom/igrs/licence/utils/HttpUtils;Lcom/igrs/licence/utils/HttpUtils$HttpCallback;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
