.class Lcom/igrs/igrsota/util/HttpUtils$1;
.super Ljava/lang/Object;
.source "HttpUtils.java"

# interfaces
.implements Lokhttp3/Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/igrsota/util/HttpUtils;->post(Ljava/lang/String;Ljava/lang/String;Lcom/igrs/igrsota/util/HttpUtils$HttpCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/igrsota/util/HttpUtils;

.field final synthetic val$callback:Lcom/igrs/igrsota/util/HttpUtils$HttpCallback;


# direct methods
.method constructor <init>(Lcom/igrs/igrsota/util/HttpUtils;Lcom/igrs/igrsota/util/HttpUtils$HttpCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 102
    iput-object p1, p0, Lcom/igrs/igrsota/util/HttpUtils$1;->this$0:Lcom/igrs/igrsota/util/HttpUtils;

    iput-object p2, p0, Lcom/igrs/igrsota/util/HttpUtils$1;->val$callback:Lcom/igrs/igrsota/util/HttpUtils$HttpCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Lokhttp3/Call;Ljava/io/IOException;)V
    .locals 2

    .line 106
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onFailure:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/igrsota/util/LogUtil;->e(Ljava/lang/String;)V

    .line 107
    invoke-virtual {p2}, Ljava/io/IOException;->printStackTrace()V

    .line 108
    iget-object p1, p0, Lcom/igrs/igrsota/util/HttpUtils$1;->this$0:Lcom/igrs/igrsota/util/HttpUtils;

    iget-object v0, p0, Lcom/igrs/igrsota/util/HttpUtils$1;->val$callback:Lcom/igrs/igrsota/util/HttpUtils$HttpCallback;

    invoke-virtual {p2}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, v0, p2}, Lcom/igrs/igrsota/util/HttpUtils;->access$000(Lcom/igrs/igrsota/util/HttpUtils;Lcom/igrs/igrsota/util/HttpUtils$HttpCallback;Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Lokhttp3/Call;Lokhttp3/Response;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 113
    invoke-virtual {p2}, Lokhttp3/Response;->isSuccessful()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 114
    invoke-virtual {p2}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object p1

    .line 115
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "onResponse:"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/igrs/igrsota/util/LogUtil;->i(Ljava/lang/String;)V

    .line 116
    iget-object p2, p0, Lcom/igrs/igrsota/util/HttpUtils$1;->this$0:Lcom/igrs/igrsota/util/HttpUtils;

    iget-object v0, p0, Lcom/igrs/igrsota/util/HttpUtils$1;->val$callback:Lcom/igrs/igrsota/util/HttpUtils$HttpCallback;

    invoke-static {p2, v0, p1}, Lcom/igrs/igrsota/util/HttpUtils;->access$100(Lcom/igrs/igrsota/util/HttpUtils;Lcom/igrs/igrsota/util/HttpUtils$HttpCallback;Ljava/lang/String;)V

    goto :goto_0

    .line 118
    :cond_0
    iget-object p1, p0, Lcom/igrs/igrsota/util/HttpUtils$1;->this$0:Lcom/igrs/igrsota/util/HttpUtils;

    iget-object v0, p0, Lcom/igrs/igrsota/util/HttpUtils$1;->val$callback:Lcom/igrs/igrsota/util/HttpUtils$HttpCallback;

    invoke-virtual {p2}, Lokhttp3/Response;->message()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, v0, p2}, Lcom/igrs/igrsota/util/HttpUtils;->access$000(Lcom/igrs/igrsota/util/HttpUtils;Lcom/igrs/igrsota/util/HttpUtils$HttpCallback;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
