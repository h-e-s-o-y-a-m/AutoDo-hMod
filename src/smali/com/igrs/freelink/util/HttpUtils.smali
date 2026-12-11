.class public Lcom/igrs/freelink/util/HttpUtils;
.super Ljava/lang/Object;
.source "HttpUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/igrs/freelink/util/HttpUtils$HttpCallback;,
        Lcom/igrs/freelink/util/HttpUtils$SingletonHolder;
    }
.end annotation


# static fields
.field public static final APIHOST:Ljava/lang/String; = "https://dp.igrsservice.com:8443/igrsapp/android/"

.field public static final BASEHOST:Ljava/lang/String; = "https://dp.igrsservice.com"

.field public static final JSON:Lokhttp3/MediaType;

.field public static final TIMEOUT:I = 0xea60

.field public static version:Ljava/lang/String; = "1.03"


# instance fields
.field private client:Lokhttp3/OkHttpClient;

.field private handler:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "application/json; charset=utf-8"

    .line 74
    invoke-static {v0}, Lokhttp3/MediaType;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v0

    sput-object v0, Lcom/igrs/freelink/util/HttpUtils;->JSON:Lokhttp3/MediaType;

    return-void
.end method

.method protected constructor <init>()V
    .locals 2

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 76
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/igrs/freelink/util/HttpUtils;->handler:Landroid/os/Handler;

    .line 68
    invoke-direct {p0}, Lcom/igrs/freelink/util/HttpUtils;->init()V

    return-void
.end method

.method static synthetic access$000(Lcom/igrs/freelink/util/HttpUtils;Lcom/igrs/freelink/util/HttpUtils$HttpCallback;Ljava/lang/String;)V
    .locals 0

    .line 34
    invoke-direct {p0, p1, p2}, Lcom/igrs/freelink/util/HttpUtils;->onError(Lcom/igrs/freelink/util/HttpUtils$HttpCallback;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$100(Lcom/igrs/freelink/util/HttpUtils;Lcom/igrs/freelink/util/HttpUtils$HttpCallback;Ljava/lang/String;)V
    .locals 0

    .line 34
    invoke-direct {p0, p1, p2}, Lcom/igrs/freelink/util/HttpUtils;->onSuccess(Lcom/igrs/freelink/util/HttpUtils$HttpCallback;Ljava/lang/String;)V

    return-void
.end method

.method public static getInstance()Lcom/igrs/freelink/util/HttpUtils;
    .locals 1

    .line 60
    sget-object v0, Lcom/igrs/freelink/util/HttpUtils$SingletonHolder;->INSTANCE:Lcom/igrs/freelink/util/HttpUtils;

    return-object v0
.end method

.method private init()V
    .locals 4

    .line 81
    new-instance v0, Lokhttp3/OkHttpClient;

    invoke-direct {v0}, Lokhttp3/OkHttpClient;-><init>()V

    iput-object v0, p0, Lcom/igrs/freelink/util/HttpUtils;->client:Lokhttp3/OkHttpClient;

    .line 84
    invoke-virtual {v0}, Lokhttp3/OkHttpClient;->newBuilder()Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 86
    new-instance v1, Lorg/apache/http/conn/ssl/AllowAllHostnameVerifier;

    invoke-direct {v1}, Lorg/apache/http/conn/ssl/AllowAllHostnameVerifier;-><init>()V

    invoke-virtual {v0, v1}, Lokhttp3/OkHttpClient$Builder;->hostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)Lokhttp3/OkHttpClient$Builder;

    .line 89
    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/32 v2, 0xea60

    invoke-virtual {v0, v2, v3, v1}, Lokhttp3/OkHttpClient$Builder;->connectTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 90
    invoke-virtual {v0, v2, v3, v1}, Lokhttp3/OkHttpClient$Builder;->writeTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 91
    invoke-virtual {v0, v2, v3, v1}, Lokhttp3/OkHttpClient$Builder;->readTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    return-void
.end method

.method public static ntspheader()Lorg/json/JSONObject;
    .locals 3

    .line 100
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "version"

    .line 102
    sget-object v2, Lcom/igrs/freelink/util/HttpUtils;->version:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object v0
.end method

.method public static ntspheaderJSONObject()Lorg/json/JSONObject;
    .locals 3

    .line 119
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "ntspheader"

    .line 121
    invoke-static {}, Lcom/igrs/freelink/util/HttpUtils;->ntspheader()Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 123
    invoke-virtual {v1}, Lorg/json/JSONException;->printStackTrace()V

    :goto_0
    return-object v0
.end method

.method public static ntspheaderString()Ljava/lang/String;
    .locals 3

    .line 110
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "ntspheader"

    .line 112
    invoke-static {}, Lcom/igrs/freelink/util/HttpUtils;->ntspheader()Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 114
    invoke-virtual {v1}, Lorg/json/JSONException;->printStackTrace()V

    .line 116
    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private onError(Lcom/igrs/freelink/util/HttpUtils$HttpCallback;Ljava/lang/String;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 331
    iget-object v0, p0, Lcom/igrs/freelink/util/HttpUtils;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/igrs/freelink/util/HttpUtils$5;

    invoke-direct {v1, p0, p1, p2}, Lcom/igrs/freelink/util/HttpUtils$5;-><init>(Lcom/igrs/freelink/util/HttpUtils;Lcom/igrs/freelink/util/HttpUtils$HttpCallback;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method private onStart(Lcom/igrs/freelink/util/HttpUtils$HttpCallback;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 314
    invoke-virtual {p1}, Lcom/igrs/freelink/util/HttpUtils$HttpCallback;->onStart()V

    :cond_0
    return-void
.end method

.method private onSuccess(Lcom/igrs/freelink/util/HttpUtils$HttpCallback;Ljava/lang/String;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 320
    iget-object v0, p0, Lcom/igrs/freelink/util/HttpUtils;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/igrs/freelink/util/HttpUtils$4;

    invoke-direct {v1, p0, p1, p2}, Lcom/igrs/freelink/util/HttpUtils$4;-><init>(Lcom/igrs/freelink/util/HttpUtils;Lcom/igrs/freelink/util/HttpUtils$HttpCallback;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method


# virtual methods
.method public get(Ljava/lang/String;Lcom/igrs/freelink/util/HttpUtils$HttpCallback;)V
    .locals 3

    .line 285
    new-instance v0, Lokhttp3/Request$Builder;

    invoke-direct {v0}, Lokhttp3/Request$Builder;-><init>()V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "https://dp.igrsservice.com:8443/igrsapp/android/"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p1

    .line 287
    invoke-direct {p0, p2}, Lcom/igrs/freelink/util/HttpUtils;->onStart(Lcom/igrs/freelink/util/HttpUtils$HttpCallback;)V

    .line 289
    iget-object v0, p0, Lcom/igrs/freelink/util/HttpUtils;->client:Lokhttp3/OkHttpClient;

    invoke-virtual {v0, p1}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p1

    new-instance v0, Lcom/igrs/freelink/util/HttpUtils$3;

    invoke-direct {v0, p0, p2}, Lcom/igrs/freelink/util/HttpUtils$3;-><init>(Lcom/igrs/freelink/util/HttpUtils;Lcom/igrs/freelink/util/HttpUtils$HttpCallback;)V

    invoke-interface {p1, v0}, Lokhttp3/Call;->enqueue(Lokhttp3/Callback;)V

    return-void
.end method

.method public post(Ljava/lang/String;Ljava/util/Map;Lcom/igrs/freelink/util/HttpUtils$HttpCallback;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Lcom/igrs/freelink/util/HttpUtils$HttpCallback;",
            ")V"
        }
    .end annotation

    .line 221
    new-instance v0, Lokhttp3/FormBody$Builder;

    invoke-direct {v0}, Lokhttp3/FormBody$Builder;-><init>()V

    if-eqz p2, :cond_0

    .line 226
    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 227
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Key = "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", Value = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 228
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Lokhttp3/FormBody$Builder;->add(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/FormBody$Builder;

    goto :goto_0

    .line 232
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "https://dp.igrsservice.com:8443/igrsapp/android/"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/igrs/common/L;->http(Ljava/lang/String;)V

    .line 233
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/igrs/common/L;->http(Ljava/lang/String;)V

    .line 235
    invoke-virtual {v0}, Lokhttp3/FormBody$Builder;->build()Lokhttp3/FormBody;

    move-result-object p2

    .line 236
    new-instance v0, Lokhttp3/Request$Builder;

    invoke-direct {v0}, Lokhttp3/Request$Builder;-><init>()V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p1

    const-string v0, "Authorization"

    const-string v1, ""

    .line 237
    invoke-virtual {p1, v0, v1}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p1

    .line 238
    invoke-virtual {p1, p2}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p1

    .line 240
    invoke-direct {p0, p3}, Lcom/igrs/freelink/util/HttpUtils;->onStart(Lcom/igrs/freelink/util/HttpUtils$HttpCallback;)V

    .line 241
    iget-object p2, p0, Lcom/igrs/freelink/util/HttpUtils;->client:Lokhttp3/OkHttpClient;

    invoke-virtual {p2, p1}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p1

    new-instance p2, Lcom/igrs/freelink/util/HttpUtils$2;

    invoke-direct {p2, p0, p3}, Lcom/igrs/freelink/util/HttpUtils$2;-><init>(Lcom/igrs/freelink/util/HttpUtils;Lcom/igrs/freelink/util/HttpUtils$HttpCallback;)V

    invoke-interface {p1, p2}, Lokhttp3/Call;->enqueue(Lokhttp3/Callback;)V

    return-void
.end method

.method public postJson(Ljava/lang/String;Ljava/lang/String;Lcom/igrs/freelink/util/HttpUtils$HttpCallback;)V
    .locals 3

    .line 152
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/igrs/freelink/util/HttpUtils;->ntspheaderString()Ljava/lang/String;

    move-result-object p2

    .line 153
    :cond_0
    sget-object v0, Lcom/igrs/freelink/util/HttpUtils;->JSON:Lokhttp3/MediaType;

    invoke-static {v0, p2}, Lokhttp3/RequestBody;->create(Lokhttp3/MediaType;Ljava/lang/String;)Lokhttp3/RequestBody;

    move-result-object v0

    .line 154
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "https://dp.igrsservice.com:8443/igrsapp/android/"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/igrs/common/L;->http(Ljava/lang/String;)V

    .line 155
    invoke-static {p2}, Lcom/igrs/common/L;->http(Ljava/lang/String;)V

    .line 156
    new-instance p2, Lokhttp3/Request$Builder;

    invoke-direct {p2}, Lokhttp3/Request$Builder;-><init>()V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p2

    invoke-virtual {p2, v0}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object p2

    invoke-virtual {p2}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p2

    .line 158
    invoke-direct {p0, p3}, Lcom/igrs/freelink/util/HttpUtils;->onStart(Lcom/igrs/freelink/util/HttpUtils$HttpCallback;)V

    .line 160
    iget-object v0, p0, Lcom/igrs/freelink/util/HttpUtils;->client:Lokhttp3/OkHttpClient;

    invoke-virtual {v0, p2}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p2

    new-instance v0, Lcom/igrs/freelink/util/HttpUtils$1;

    invoke-direct {v0, p0, p1, p3}, Lcom/igrs/freelink/util/HttpUtils$1;-><init>(Lcom/igrs/freelink/util/HttpUtils;Ljava/lang/String;Lcom/igrs/freelink/util/HttpUtils$HttpCallback;)V

    invoke-interface {p2, v0}, Lokhttp3/Call;->enqueue(Lokhttp3/Callback;)V

    return-void
.end method
