.class public final Lcom/igrs/licence/LicenceHelper$createActiveOrder$1;
.super Lcom/igrs/licence/utils/HttpUtils$HttpCallback;
.source "LicenceHelper.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/licence/LicenceHelper;->createActiveOrder(Lcom/igrs/licence/entity/ActiveParam;Lcom/igrs/licence/LicenceHelper$LicenceBack;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001f\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0012\u0010\u0002\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u0016J\u0012\u0010\u0006\u001a\u00020\u00032\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0008H\u0016\u00a8\u0006\t"
    }
    d2 = {
        "com/igrs/licence/LicenceHelper$createActiveOrder$1",
        "Lcom/igrs/licence/utils/HttpUtils$HttpCallback;",
        "onError",
        "",
        "msg",
        "",
        "onSuccess",
        "data",
        "Lokhttp3/ResponseBody;",
        "licence_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x7,
        0x1
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $licenceBack:Lcom/igrs/licence/LicenceHelper$LicenceBack;


# direct methods
.method constructor <init>(Lcom/igrs/licence/LicenceHelper$LicenceBack;)V
    .locals 0

    iput-object p1, p0, Lcom/igrs/licence/LicenceHelper$createActiveOrder$1;->$licenceBack:Lcom/igrs/licence/LicenceHelper$LicenceBack;

    .line 97
    invoke-direct {p0}, Lcom/igrs/licence/utils/HttpUtils$HttpCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 1

    .line 119
    invoke-super {p0, p1}, Lcom/igrs/licence/utils/HttpUtils$HttpCallback;->onError(Ljava/lang/String;)V

    .line 120
    iget-object v0, p0, Lcom/igrs/licence/LicenceHelper$createActiveOrder$1;->$licenceBack:Lcom/igrs/licence/LicenceHelper$LicenceBack;

    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    invoke-interface {v0, p1}, Lcom/igrs/licence/LicenceHelper$LicenceBack;->onFailure(Ljava/lang/String;)V

    return-void
.end method

.method public onSuccess(Lokhttp3/ResponseBody;)V
    .locals 4

    const-string v0, "msg"

    if-eqz p1, :cond_2

    .line 99
    iget-object v1, p0, Lcom/igrs/licence/LicenceHelper$createActiveOrder$1;->$licenceBack:Lcom/igrs/licence/LicenceHelper$LicenceBack;

    .line 101
    :try_start_0
    invoke-virtual {p1}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object p1

    .line 102
    invoke-static {p1}, Lcom/igrs/licence/utils/LogUtil;->i(Ljava/lang/String;)V

    .line 103
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "code"

    .line 104
    invoke-virtual {v2, p1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    const/16 v3, 0xc8

    if-ne p1, v3, :cond_0

    const-string p1, "data"

    .line 106
    invoke-virtual {v2, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "dataStr"

    .line 107
    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v1, p1}, Lcom/igrs/licence/LicenceHelper$LicenceBack;->onSuccess(Ljava/lang/String;)V

    goto :goto_0

    .line 109
    :cond_0
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 110
    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v1, p1}, Lcom/igrs/licence/LicenceHelper$LicenceBack;->onFailure(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 113
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_1

    const-string p1, ""

    :cond_1
    invoke-interface {v1, p1}, Lcom/igrs/licence/LicenceHelper$LicenceBack;->onFailure(Ljava/lang/String;)V

    .line 99
    :goto_0
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    :goto_1
    if-nez p1, :cond_3

    .line 115
    iget-object p1, p0, Lcom/igrs/licence/LicenceHelper$createActiveOrder$1;->$licenceBack:Lcom/igrs/licence/LicenceHelper$LicenceBack;

    const-string v0, "ResponseBody is null"

    invoke-interface {p1, v0}, Lcom/igrs/licence/LicenceHelper$LicenceBack;->onFailure(Ljava/lang/String;)V

    :cond_3
    return-void
.end method
