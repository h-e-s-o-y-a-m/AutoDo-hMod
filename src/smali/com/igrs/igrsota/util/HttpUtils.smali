.class public Lcom/igrs/igrsota/util/HttpUtils;
.super Ljava/lang/Object;
.source "HttpUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/igrs/igrsota/util/HttpUtils$HttpCallback;,
        Lcom/igrs/igrsota/util/HttpUtils$SingletonHolder;
    }
.end annotation


# static fields
.field public static final JSON:Lokhttp3/MediaType;

.field public static final TIMEOUT:I = 0xea60

.field public static version:Ljava/lang/String;


# instance fields
.field private client:Lokhttp3/OkHttpClient;

.field private final handler:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "application/json; charset=utf-8"

    .line 36
    invoke-static {v0}, Lokhttp3/MediaType;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v0

    sput-object v0, Lcom/igrs/igrsota/util/HttpUtils;->JSON:Lokhttp3/MediaType;

    const-string v0, "1.03"

    .line 37
    sput-object v0, Lcom/igrs/igrsota/util/HttpUtils;->version:Ljava/lang/String;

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

    iput-object v0, p0, Lcom/igrs/igrsota/util/HttpUtils;->handler:Landroid/os/Handler;

    .line 59
    invoke-direct {p0}, Lcom/igrs/igrsota/util/HttpUtils;->init()V

    return-void
.end method

.method static synthetic access$000(Lcom/igrs/igrsota/util/HttpUtils;Lcom/igrs/igrsota/util/HttpUtils$HttpCallback;Ljava/lang/String;)V
    .locals 0

    .line 30
    invoke-direct {p0, p1, p2}, Lcom/igrs/igrsota/util/HttpUtils;->onError(Lcom/igrs/igrsota/util/HttpUtils$HttpCallback;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$100(Lcom/igrs/igrsota/util/HttpUtils;Lcom/igrs/igrsota/util/HttpUtils$HttpCallback;Ljava/lang/String;)V
    .locals 0

    .line 30
    invoke-direct {p0, p1, p2}, Lcom/igrs/igrsota/util/HttpUtils;->onSuccess(Lcom/igrs/igrsota/util/HttpUtils$HttpCallback;Ljava/lang/String;)V

    return-void
.end method

.method private getApiHost()Ljava/lang/StringBuilder;
    .locals 2

    .line 125
    invoke-direct {p0}, Lcom/igrs/igrsota/util/HttpUtils;->getBaseHost()Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/application-service/app/version/anon/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    return-object v0
.end method

.method private getBaseHost()Ljava/lang/StringBuilder;
    .locals 2

    .line 129
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https://api.auto-link.com.cn/autosee/geely/fx11"

    .line 131
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-object v0
.end method

.method public static getInstance()Lcom/igrs/igrsota/util/HttpUtils;
    .locals 1

    .line 51
    sget-object v0, Lcom/igrs/igrsota/util/HttpUtils$SingletonHolder;->INSTANCE:Lcom/igrs/igrsota/util/HttpUtils;

    return-object v0
.end method

.method private init()V
    .locals 4

    .line 66
    new-instance v0, Lokhttp3/OkHttpClient;

    invoke-direct {v0}, Lokhttp3/OkHttpClient;-><init>()V

    iput-object v0, p0, Lcom/igrs/igrsota/util/HttpUtils;->client:Lokhttp3/OkHttpClient;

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

    invoke-virtual {v0, v2, v3, v1}, Lokhttp3/OkHttpClient$Builder;->writeTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v2, v3, v1}, Lokhttp3/OkHttpClient$Builder;->readTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    return-void
.end method

.method private onError(Lcom/igrs/igrsota/util/HttpUtils$HttpCallback;Ljava/lang/String;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 154
    iget-object v0, p0, Lcom/igrs/igrsota/util/HttpUtils;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/igrs/igrsota/util/HttpUtils$3;

    invoke-direct {v1, p0, p1, p2}, Lcom/igrs/igrsota/util/HttpUtils$3;-><init>(Lcom/igrs/igrsota/util/HttpUtils;Lcom/igrs/igrsota/util/HttpUtils$HttpCallback;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method private onStart(Lcom/igrs/igrsota/util/HttpUtils$HttpCallback;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 137
    invoke-virtual {p1}, Lcom/igrs/igrsota/util/HttpUtils$HttpCallback;->onStart()V

    :cond_0
    return-void
.end method

.method private onSuccess(Lcom/igrs/igrsota/util/HttpUtils$HttpCallback;Ljava/lang/String;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 143
    iget-object v0, p0, Lcom/igrs/igrsota/util/HttpUtils;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/igrs/igrsota/util/HttpUtils$2;

    invoke-direct {v1, p0, p1, p2}, Lcom/igrs/igrsota/util/HttpUtils$2;-><init>(Lcom/igrs/igrsota/util/HttpUtils;Lcom/igrs/igrsota/util/HttpUtils$HttpCallback;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method


# virtual methods
.method public post(Ljava/lang/String;Ljava/lang/String;Lcom/igrs/igrsota/util/HttpUtils$HttpCallback;)V
    .locals 3

    .line 88
    :try_start_0
    sget-object v0, Lcom/igrs/igrsota/VersionHelper;->application:Landroid/app/Application;

    invoke-static {v0}, Lcom/igrs/igrsota/util/RSAUtils;->getAuthorization(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 90
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 91
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "post->e:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/igrsota/util/LogUtil;->e(Ljava/lang/String;)V

    const-string v0, ""

    .line 97
    :goto_0
    sget-object v1, Lcom/igrs/igrsota/util/HttpUtils;->JSON:Lokhttp3/MediaType;

    invoke-static {v1, p2}, Lokhttp3/RequestBody;->create(Lokhttp3/MediaType;Ljava/lang/String;)Lokhttp3/RequestBody;

    move-result-object p2

    .line 98
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "url="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/igrs/igrsota/util/HttpUtils;->getApiHost()Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "HttpUtils"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 99
    new-instance v1, Lokhttp3/Request$Builder;

    invoke-direct {v1}, Lokhttp3/Request$Builder;-><init>()V

    invoke-direct {p0}, Lcom/igrs/igrsota/util/HttpUtils;->getApiHost()Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p1

    const-string v1, "Authorization"

    invoke-virtual {p1, v1, v0}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p1

    invoke-virtual {p1, p2}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p1

    .line 101
    invoke-direct {p0, p3}, Lcom/igrs/igrsota/util/HttpUtils;->onStart(Lcom/igrs/igrsota/util/HttpUtils$HttpCallback;)V

    .line 102
    iget-object p2, p0, Lcom/igrs/igrsota/util/HttpUtils;->client:Lokhttp3/OkHttpClient;

    invoke-virtual {p2, p1}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p1

    new-instance p2, Lcom/igrs/igrsota/util/HttpUtils$1;

    invoke-direct {p2, p0, p3}, Lcom/igrs/igrsota/util/HttpUtils$1;-><init>(Lcom/igrs/igrsota/util/HttpUtils;Lcom/igrs/igrsota/util/HttpUtils$HttpCallback;)V

    invoke-interface {p1, p2}, Lokhttp3/Call;->enqueue(Lokhttp3/Callback;)V

    return-void
.end method
