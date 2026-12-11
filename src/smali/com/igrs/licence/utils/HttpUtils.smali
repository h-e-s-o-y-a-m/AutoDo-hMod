.class public Lcom/igrs/licence/utils/HttpUtils;
.super Ljava/lang/Object;
.source "HttpUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/igrs/licence/utils/HttpUtils$HttpCallback;,
        Lcom/igrs/licence/utils/HttpUtils$SingletonHolder;
    }
.end annotation


# static fields
.field public static final TIMEOUT:I = 0xea60

.field public static version:Ljava/lang/String; = "1.03"


# instance fields
.field private client:Lokhttp3/OkHttpClient;

.field private final handler:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method protected constructor <init>()V
    .locals 2

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/igrs/licence/utils/HttpUtils;->handler:Landroid/os/Handler;

    .line 59
    invoke-direct {p0}, Lcom/igrs/licence/utils/HttpUtils;->init()V

    return-void
.end method

.method static synthetic access$000(Lcom/igrs/licence/utils/HttpUtils;Lcom/igrs/licence/utils/HttpUtils$HttpCallback;Ljava/lang/String;)V
    .locals 0

    .line 32
    invoke-direct {p0, p1, p2}, Lcom/igrs/licence/utils/HttpUtils;->onError(Lcom/igrs/licence/utils/HttpUtils$HttpCallback;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$100(Lcom/igrs/licence/utils/HttpUtils;Lcom/igrs/licence/utils/HttpUtils$HttpCallback;Lokhttp3/ResponseBody;)V
    .locals 0

    .line 32
    invoke-direct {p0, p1, p2}, Lcom/igrs/licence/utils/HttpUtils;->onSuccess(Lcom/igrs/licence/utils/HttpUtils$HttpCallback;Lokhttp3/ResponseBody;)V

    return-void
.end method

.method private apiHost(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 170
    invoke-direct {p0}, Lcom/igrs/licence/utils/HttpUtils;->baseHost()Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private baseHost()Ljava/lang/StringBuilder;
    .locals 3

    .line 174
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https://"

    .line 175
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 176
    sget-object v2, Lcom/igrs/licence/LicenceHelper;->INSTANCE:Lcom/igrs/licence/LicenceHelper;

    invoke-virtual {v2}, Lcom/igrs/licence/LicenceHelper;->isTest()Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "testactivation"

    goto :goto_0

    :cond_0
    const-string v2, "activation"

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".igrsservice.com"

    .line 177
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-object v0
.end method

.method public static getInstance()Lcom/igrs/licence/utils/HttpUtils;
    .locals 1

    .line 51
    sget-object v0, Lcom/igrs/licence/utils/HttpUtils$SingletonHolder;->INSTANCE:Lcom/igrs/licence/utils/HttpUtils;

    return-object v0
.end method

.method private init()V
    .locals 4

    .line 66
    new-instance v0, Lokhttp3/OkHttpClient;

    invoke-direct {v0}, Lokhttp3/OkHttpClient;-><init>()V

    iput-object v0, p0, Lcom/igrs/licence/utils/HttpUtils;->client:Lokhttp3/OkHttpClient;

    .line 68
    invoke-virtual {v0}, Lokhttp3/OkHttpClient;->newBuilder()Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 70
    new-instance v1, Lorg/apache/http/conn/ssl/AllowAllHostnameVerifier;

    invoke-direct {v1}, Lorg/apache/http/conn/ssl/AllowAllHostnameVerifier;-><init>()V

    invoke-virtual {v0, v1}, Lokhttp3/OkHttpClient$Builder;->hostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)Lokhttp3/OkHttpClient$Builder;

    .line 73
    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/32 v2, 0xea60

    invoke-virtual {v0, v2, v3, v1}, Lokhttp3/OkHttpClient$Builder;->connectTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 74
    invoke-virtual {v0, v2, v3, v1}, Lokhttp3/OkHttpClient$Builder;->writeTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 75
    invoke-virtual {v0, v2, v3, v1}, Lokhttp3/OkHttpClient$Builder;->readTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    return-void
.end method

.method private onError(Lcom/igrs/licence/utils/HttpUtils$HttpCallback;Ljava/lang/String;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 200
    iget-object v0, p0, Lcom/igrs/licence/utils/HttpUtils;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/igrs/licence/utils/HttpUtils$4;

    invoke-direct {v1, p0, p1, p2}, Lcom/igrs/licence/utils/HttpUtils$4;-><init>(Lcom/igrs/licence/utils/HttpUtils;Lcom/igrs/licence/utils/HttpUtils$HttpCallback;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method private onStart(Lcom/igrs/licence/utils/HttpUtils$HttpCallback;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 183
    invoke-virtual {p1}, Lcom/igrs/licence/utils/HttpUtils$HttpCallback;->onStart()V

    :cond_0
    return-void
.end method

.method private onSuccess(Lcom/igrs/licence/utils/HttpUtils$HttpCallback;Lokhttp3/ResponseBody;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 189
    iget-object v0, p0, Lcom/igrs/licence/utils/HttpUtils;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/igrs/licence/utils/HttpUtils$3;

    invoke-direct {v1, p0, p1, p2}, Lcom/igrs/licence/utils/HttpUtils$3;-><init>(Lcom/igrs/licence/utils/HttpUtils;Lcom/igrs/licence/utils/HttpUtils$HttpCallback;Lokhttp3/ResponseBody;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method


# virtual methods
.method public post(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Lcom/igrs/licence/utils/HttpUtils$HttpCallback;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/igrs/licence/utils/HttpUtils$HttpCallback;",
            ")V"
        }
    .end annotation

    .line 91
    new-instance v0, Lokhttp3/FormBody$Builder;

    invoke-direct {v0}, Lokhttp3/FormBody$Builder;-><init>()V

    if-eqz p1, :cond_0

    .line 96
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 97
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Key = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", Value = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/igrs/licence/utils/LogUtil;->i(Ljava/lang/String;)V

    .line 98
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lokhttp3/FormBody$Builder;->add(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/FormBody$Builder;

    goto :goto_0

    .line 102
    :cond_0
    invoke-virtual {v0}, Lokhttp3/FormBody$Builder;->build()Lokhttp3/FormBody;

    move-result-object p1

    .line 103
    new-instance v0, Lokhttp3/Request$Builder;

    invoke-direct {v0}, Lokhttp3/Request$Builder;-><init>()V

    invoke-direct {p0, p3}, Lcom/igrs/licence/utils/HttpUtils;->apiHost(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p3

    const-string v0, "Authorization"

    .line 104
    invoke-virtual {p3, v0, p2}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p2

    .line 105
    invoke-virtual {p2, p1}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p1

    .line 107
    invoke-direct {p0, p4}, Lcom/igrs/licence/utils/HttpUtils;->onStart(Lcom/igrs/licence/utils/HttpUtils$HttpCallback;)V

    .line 108
    iget-object p2, p0, Lcom/igrs/licence/utils/HttpUtils;->client:Lokhttp3/OkHttpClient;

    invoke-virtual {p2, p1}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p1

    new-instance p2, Lcom/igrs/licence/utils/HttpUtils$1;

    invoke-direct {p2, p0, p4}, Lcom/igrs/licence/utils/HttpUtils$1;-><init>(Lcom/igrs/licence/utils/HttpUtils;Lcom/igrs/licence/utils/HttpUtils$HttpCallback;)V

    invoke-interface {p1, p2}, Lokhttp3/Call;->enqueue(Lokhttp3/Callback;)V

    return-void
.end method

.method public postJson(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Lcom/igrs/licence/utils/HttpUtils$HttpCallback;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/igrs/licence/utils/HttpUtils$HttpCallback;",
            ")V"
        }
    .end annotation

    .line 139
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    .line 141
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "jsonObject="

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/licence/utils/LogUtil;->w(Ljava/lang/String;)V

    const-string p1, "application/json"

    .line 142
    invoke-static {p1}, Lokhttp3/MediaType;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object p1

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lokhttp3/RequestBody;->create(Lokhttp3/MediaType;Ljava/lang/String;)Lokhttp3/RequestBody;

    move-result-object p1

    .line 143
    new-instance v0, Lokhttp3/Request$Builder;

    invoke-direct {v0}, Lokhttp3/Request$Builder;-><init>()V

    invoke-direct {p0, p3}, Lcom/igrs/licence/utils/HttpUtils;->apiHost(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p3

    const-string v0, "Authorization"

    .line 144
    invoke-virtual {p3, v0, p2}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p2

    .line 145
    invoke-virtual {p2, p1}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p1

    .line 147
    invoke-direct {p0, p4}, Lcom/igrs/licence/utils/HttpUtils;->onStart(Lcom/igrs/licence/utils/HttpUtils$HttpCallback;)V

    .line 148
    iget-object p2, p0, Lcom/igrs/licence/utils/HttpUtils;->client:Lokhttp3/OkHttpClient;

    invoke-virtual {p2, p1}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p1

    new-instance p2, Lcom/igrs/licence/utils/HttpUtils$2;

    invoke-direct {p2, p0, p4}, Lcom/igrs/licence/utils/HttpUtils$2;-><init>(Lcom/igrs/licence/utils/HttpUtils;Lcom/igrs/licence/utils/HttpUtils$HttpCallback;)V

    invoke-interface {p1, p2}, Lokhttp3/Call;->enqueue(Lokhttp3/Callback;)V

    return-void
.end method
