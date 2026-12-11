.class public final Lcom/igrs/licence/LicenceHelper;
.super Ljava/lang/Object;
.source "LicenceHelper.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/igrs/licence/LicenceHelper$LicenceBack;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u00c6\u0002\u0018\u00002\u00020\u0001:\u0001\u0014B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0016\u0010\u0008\u001a\u00020\u00042\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000cJ\u0016\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0012J\u0016\u0010\u0013\u001a\u00020\u000e2\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u0011\u001a\u00020\u0012R\u001a\u0010\u0003\u001a\u00020\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0003\u0010\u0005\"\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u0015"
    }
    d2 = {
        "Lcom/igrs/licence/LicenceHelper;",
        "",
        "()V",
        "isTest",
        "",
        "()Z",
        "setTest",
        "(Z)V",
        "checkLicence",
        "licenceParam",
        "Lcom/igrs/licence/entity/LicenceParam;",
        "licence",
        "",
        "createActiveOrder",
        "",
        "activeParam",
        "Lcom/igrs/licence/entity/ActiveParam;",
        "licenceBack",
        "Lcom/igrs/licence/LicenceHelper$LicenceBack;",
        "downloadLicence",
        "LicenceBack",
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


# static fields
.field public static final INSTANCE:Lcom/igrs/licence/LicenceHelper;

.field private static isTest:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/igrs/licence/LicenceHelper;

    invoke-direct {v0}, Lcom/igrs/licence/LicenceHelper;-><init>()V

    sput-object v0, Lcom/igrs/licence/LicenceHelper;->INSTANCE:Lcom/igrs/licence/LicenceHelper;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final checkLicence(Lcom/igrs/licence/entity/LicenceParam;Ljava/lang/String;)Z
    .locals 8

    const-string v0, "licenceParam"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "licence"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 63
    :try_start_0
    invoke-static {p2}, Lcom/igrs/licence/utils/RSAUtils;->decrypt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 64
    move-object v1, p2

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    return v0

    :cond_0
    const-string v1, "decrypt"

    .line 68
    invoke-static {p2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v2, p2

    check-cast v2, Ljava/lang/CharSequence;

    const-string p2, "#"

    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x6

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object p2

    .line 70
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x4

    if-ge v1, v2, :cond_1

    return v0

    .line 73
    :cond_1
    invoke-virtual {p1}, Lcom/igrs/licence/entity/LicenceParam;->getDeviceMace()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 74
    invoke-virtual {p1}, Lcom/igrs/licence/entity/LicenceParam;->getPackageName()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x3

    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p1, :cond_2

    return v2

    :catch_0
    move-exception p1

    .line 78
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_2
    return v0
.end method

.method public final createActiveOrder(Lcom/igrs/licence/entity/ActiveParam;Lcom/igrs/licence/LicenceHelper$LicenceBack;)V
    .locals 3

    const-string v0, "activeParam"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "licenceBack"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 84
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    const-string v1, "activeType"

    const-string v2, "1"

    .line 85
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "appName"

    .line 86
    invoke-virtual {p1}, Lcom/igrs/licence/entity/ActiveParam;->getAppName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "appVersion"

    .line 87
    invoke-virtual {p1}, Lcom/igrs/licence/entity/ActiveParam;->getAppVersion()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    invoke-virtual {p1}, Lcom/igrs/licence/entity/ActiveParam;->getVersionCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "versionCode"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "deviceType"

    .line 89
    invoke-virtual {p1}, Lcom/igrs/licence/entity/ActiveParam;->getDeviceType()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "enterpriseInfo"

    .line 90
    invoke-virtual {p1}, Lcom/igrs/licence/entity/ActiveParam;->getEnterpriseInfo()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "isBatchActive"

    const-string v2, "Y"

    .line 91
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "sn"

    .line 92
    invoke-virtual {p1}, Lcom/igrs/licence/entity/ActiveParam;->getSn()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "packageName"

    .line 93
    invoke-virtual {p1}, Lcom/igrs/licence/entity/ActiveParam;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 95
    invoke-static {}, Lcom/igrs/licence/utils/HttpUtils;->getInstance()Lcom/igrs/licence/utils/HttpUtils;

    move-result-object p1

    .line 96
    invoke-static {}, Lcom/igrs/licence/utils/RSAUtils;->getAuthorization()Ljava/lang/String;

    move-result-object v1

    .line 97
    new-instance v2, Lcom/igrs/licence/LicenceHelper$createActiveOrder$1;

    invoke-direct {v2, p2}, Lcom/igrs/licence/LicenceHelper$createActiveOrder$1;-><init>(Lcom/igrs/licence/LicenceHelper$LicenceBack;)V

    check-cast v2, Lcom/igrs/licence/utils/HttpUtils$HttpCallback;

    const-string p2, "/aop/aoc/createSingleDeviceLicense"

    .line 96
    invoke-virtual {p1, v0, v1, p2, v2}, Lcom/igrs/licence/utils/HttpUtils;->postJson(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Lcom/igrs/licence/utils/HttpUtils$HttpCallback;)V

    return-void
.end method

.method public final downloadLicence(Lcom/igrs/licence/entity/LicenceParam;Lcom/igrs/licence/LicenceHelper$LicenceBack;)V
    .locals 3

    const-string v0, "licenceParam"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "licenceBack"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 23
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    const-string v1, "deviceMac"

    .line 24
    invoke-virtual {p1}, Lcom/igrs/licence/entity/LicenceParam;->getDeviceMace()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "packageName"

    .line 25
    invoke-virtual {p1}, Lcom/igrs/licence/entity/LicenceParam;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "appVersion"

    .line 26
    invoke-virtual {p1}, Lcom/igrs/licence/entity/LicenceParam;->getAppVersion()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 28
    invoke-static {}, Lcom/igrs/licence/utils/HttpUtils;->getInstance()Lcom/igrs/licence/utils/HttpUtils;

    move-result-object p1

    .line 29
    invoke-static {}, Lcom/igrs/licence/utils/RSAUtils;->getAuthorization()Ljava/lang/String;

    move-result-object v1

    .line 30
    new-instance v2, Lcom/igrs/licence/LicenceHelper$downloadLicence$1;

    invoke-direct {v2, p2}, Lcom/igrs/licence/LicenceHelper$downloadLicence$1;-><init>(Lcom/igrs/licence/LicenceHelper$LicenceBack;)V

    check-cast v2, Lcom/igrs/licence/utils/HttpUtils$HttpCallback;

    const-string p2, "/api/adc/selectAppActiveInfo"

    .line 29
    invoke-virtual {p1, v0, v1, p2, v2}, Lcom/igrs/licence/utils/HttpUtils;->post(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Lcom/igrs/licence/utils/HttpUtils$HttpCallback;)V

    return-void
.end method

.method public final isTest()Z
    .locals 1

    .line 17
    sget-boolean v0, Lcom/igrs/licence/LicenceHelper;->isTest:Z

    return v0
.end method

.method public final setTest(Z)V
    .locals 0

    .line 17
    sput-boolean p1, Lcom/igrs/licence/LicenceHelper;->isTest:Z

    return-void
.end method
