.class Lcom/igrs/igrsota/VersionHelper$2;
.super Lcom/igrs/igrsota/util/HttpUtils$HttpCallback;
.source "VersionHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/igrsota/VersionHelper;->getServerVerCode(ILjava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final gson:Lcom/google/gson/Gson;

.field final synthetic this$0:Lcom/igrs/igrsota/VersionHelper;

.field final synthetic val$versionCode:I


# direct methods
.method constructor <init>(Lcom/igrs/igrsota/VersionHelper;I)V
    .locals 0

    .line 125
    iput-object p1, p0, Lcom/igrs/igrsota/VersionHelper$2;->this$0:Lcom/igrs/igrsota/VersionHelper;

    iput p2, p0, Lcom/igrs/igrsota/VersionHelper$2;->val$versionCode:I

    invoke-direct {p0}, Lcom/igrs/igrsota/util/HttpUtils$HttpCallback;-><init>()V

    .line 126
    new-instance p1, Lcom/google/gson/Gson;

    invoke-direct {p1}, Lcom/google/gson/Gson;-><init>()V

    iput-object p1, p0, Lcom/igrs/igrsota/VersionHelper$2;->gson:Lcom/google/gson/Gson;

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 2

    .line 192
    invoke-super {p0, p1}, Lcom/igrs/igrsota/util/HttpUtils$HttpCallback;->onError(Ljava/lang/String;)V

    .line 193
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onError:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/igrsota/util/LogUtil;->e(Ljava/lang/String;)V

    .line 194
    iget-object p1, p0, Lcom/igrs/igrsota/VersionHelper$2;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {p1}, Lcom/igrs/igrsota/VersionHelper;->access$000(Lcom/igrs/igrsota/VersionHelper;)Ljava/util/Timer;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 195
    iget-object p1, p0, Lcom/igrs/igrsota/VersionHelper$2;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {p1}, Lcom/igrs/igrsota/VersionHelper;->access$000(Lcom/igrs/igrsota/VersionHelper;)Ljava/util/Timer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/Timer;->cancel()V

    .line 196
    iget-object p1, p0, Lcom/igrs/igrsota/VersionHelper$2;->this$0:Lcom/igrs/igrsota/VersionHelper;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/igrs/igrsota/VersionHelper;->access$002(Lcom/igrs/igrsota/VersionHelper;Ljava/util/Timer;)Ljava/util/Timer;

    .line 198
    :cond_0
    iget-object p1, p0, Lcom/igrs/igrsota/VersionHelper$2;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {p1}, Lcom/igrs/igrsota/VersionHelper;->access$200(Lcom/igrs/igrsota/VersionHelper;)Lcom/igrs/igrsota/VersionHelper$VersionBack;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 199
    iget-object p1, p0, Lcom/igrs/igrsota/VersionHelper$2;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {p1}, Lcom/igrs/igrsota/VersionHelper;->access$200(Lcom/igrs/igrsota/VersionHelper;)Lcom/igrs/igrsota/VersionHelper$VersionBack;

    move-result-object p1

    sget-object v0, Lcom/igrs/igrsota/VersionHelper;->application:Landroid/app/Application;

    sget v1, Lcom/igrs/igrsota/R$string;->check_version_error:I

    invoke-virtual {v0, v1}, Landroid/app/Application;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    invoke-interface {p1, v1, v0}, Lcom/igrs/igrsota/VersionHelper$VersionBack;->versionCallback(ILjava/lang/String;)V

    :cond_1
    return-void
.end method

.method public onSuccess(Ljava/lang/String;)V
    .locals 7

    const-string v0, "HttpUtils"

    const-string v1, "------>size="

    const-string v2, "versionData="

    const-string v3, "------>"

    const-string v4, "onSuccess data:"

    .line 130
    iget-object v5, p0, Lcom/igrs/igrsota/VersionHelper$2;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {v5}, Lcom/igrs/igrsota/VersionHelper;->access$000(Lcom/igrs/igrsota/VersionHelper;)Ljava/util/Timer;

    move-result-object v5

    if-eqz v5, :cond_0

    .line 131
    iget-object v5, p0, Lcom/igrs/igrsota/VersionHelper$2;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {v5}, Lcom/igrs/igrsota/VersionHelper;->access$000(Lcom/igrs/igrsota/VersionHelper;)Ljava/util/Timer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/Timer;->cancel()V

    .line 132
    iget-object v5, p0, Lcom/igrs/igrsota/VersionHelper$2;->this$0:Lcom/igrs/igrsota/VersionHelper;

    const/4 v6, 0x0

    invoke-static {v5, v6}, Lcom/igrs/igrsota/VersionHelper;->access$002(Lcom/igrs/igrsota/VersionHelper;Ljava/util/Timer;)Ljava/util/Timer;

    .line 134
    :cond_0
    invoke-static {}, Lcom/igrs/igrsota/util/ToastUtil;->getInstance()Lcom/igrs/igrsota/util/ToastUtil;

    move-result-object v5

    invoke-virtual {v5}, Lcom/igrs/igrsota/util/ToastUtil;->cancel()V

    const/4 v5, 0x2

    .line 136
    :try_start_0
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 138
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "code"

    .line 139
    invoke-virtual {v4, p1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    const/16 v6, 0xc8

    if-ne p1, v6, :cond_6

    const-string p1, "data"

    .line 141
    invoke-virtual {v4, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 143
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 144
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 145
    iget-object p1, p0, Lcom/igrs/igrsota/VersionHelper$2;->this$0:Lcom/igrs/igrsota/VersionHelper;

    new-instance v4, Lcom/igrs/igrsota/entity/VersionData;

    invoke-direct {v4}, Lcom/igrs/igrsota/entity/VersionData;-><init>()V

    invoke-static {p1, v4}, Lcom/igrs/igrsota/VersionHelper;->access$102(Lcom/igrs/igrsota/VersionHelper;Lcom/igrs/igrsota/entity/VersionData;)Lcom/igrs/igrsota/entity/VersionData;

    .line 146
    iget-object p1, p0, Lcom/igrs/igrsota/VersionHelper$2;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {p1}, Lcom/igrs/igrsota/VersionHelper;->access$100(Lcom/igrs/igrsota/VersionHelper;)Lcom/igrs/igrsota/entity/VersionData;

    move-result-object p1

    const-string v4, "status"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    iput v4, p1, Lcom/igrs/igrsota/entity/VersionData;->status:I

    .line 147
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/igrs/igrsota/VersionHelper$2;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {v2}, Lcom/igrs/igrsota/VersionHelper;->access$100(Lcom/igrs/igrsota/VersionHelper;)Lcom/igrs/igrsota/entity/VersionData;

    move-result-object v2

    invoke-virtual {v2}, Lcom/igrs/igrsota/entity/VersionData;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 148
    iget-object p1, p0, Lcom/igrs/igrsota/VersionHelper$2;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {p1}, Lcom/igrs/igrsota/VersionHelper;->access$100(Lcom/igrs/igrsota/VersionHelper;)Lcom/igrs/igrsota/entity/VersionData;

    move-result-object p1

    iget p1, p1, Lcom/igrs/igrsota/entity/VersionData;->status:I

    const/4 v2, 0x0

    if-nez p1, :cond_1

    .line 149
    iget-object p1, p0, Lcom/igrs/igrsota/VersionHelper$2;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {p1}, Lcom/igrs/igrsota/VersionHelper;->access$200(Lcom/igrs/igrsota/VersionHelper;)Lcom/igrs/igrsota/VersionHelper$VersionBack;

    move-result-object p1

    if-eqz p1, :cond_6

    const-string p1, "\u5f53\u524d\u7248\u672c\u5df2\u662f\u6700\u65b0"

    .line 150
    invoke-static {p1}, Lcom/igrs/igrsota/util/LogUtil;->i(Ljava/lang/String;)V

    .line 151
    iget-object p1, p0, Lcom/igrs/igrsota/VersionHelper$2;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {p1}, Lcom/igrs/igrsota/VersionHelper;->access$200(Lcom/igrs/igrsota/VersionHelper;)Lcom/igrs/igrsota/VersionHelper$VersionBack;

    move-result-object p1

    sget-object v0, Lcom/igrs/igrsota/VersionHelper;->application:Landroid/app/Application;

    sget v1, Lcom/igrs/igrsota/R$string;->newest_version:I

    invoke-virtual {v0, v1}, Landroid/app/Application;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v2, v0}, Lcom/igrs/igrsota/VersionHelper$VersionBack;->versionCallback(ILjava/lang/String;)V

    goto/16 :goto_1

    .line 154
    :cond_1
    iget-object p1, p0, Lcom/igrs/igrsota/VersionHelper$2;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {p1}, Lcom/igrs/igrsota/VersionHelper;->access$100(Lcom/igrs/igrsota/VersionHelper;)Lcom/igrs/igrsota/entity/VersionData;

    move-result-object p1

    const-string v4, "versionCode"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    iput v4, p1, Lcom/igrs/igrsota/entity/VersionData;->versionCode:I

    .line 155
    iget-object p1, p0, Lcom/igrs/igrsota/VersionHelper$2;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {p1}, Lcom/igrs/igrsota/VersionHelper;->access$100(Lcom/igrs/igrsota/VersionHelper;)Lcom/igrs/igrsota/entity/VersionData;

    move-result-object p1

    const-string v4, "versionName"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p1, Lcom/igrs/igrsota/entity/VersionData;->versionName:Ljava/lang/String;

    .line 156
    iget-object p1, p0, Lcom/igrs/igrsota/VersionHelper$2;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {p1}, Lcom/igrs/igrsota/VersionHelper;->access$100(Lcom/igrs/igrsota/VersionHelper;)Lcom/igrs/igrsota/entity/VersionData;

    move-result-object p1

    const-string v4, "description"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p1, Lcom/igrs/igrsota/entity/VersionData;->description:Ljava/lang/String;

    .line 157
    iget-object p1, p0, Lcom/igrs/igrsota/VersionHelper$2;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {p1}, Lcom/igrs/igrsota/VersionHelper;->access$100(Lcom/igrs/igrsota/VersionHelper;)Lcom/igrs/igrsota/entity/VersionData;

    move-result-object p1

    const-string v4, "downloadUrl"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p1, Lcom/igrs/igrsota/entity/VersionData;->downloadUrl:Ljava/lang/String;

    .line 158
    iget-object p1, p0, Lcom/igrs/igrsota/VersionHelper$2;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {p1}, Lcom/igrs/igrsota/VersionHelper;->access$100(Lcom/igrs/igrsota/VersionHelper;)Lcom/igrs/igrsota/entity/VersionData;

    move-result-object v4

    iget v4, v4, Lcom/igrs/igrsota/entity/VersionData;->status:I

    if-ne v5, v4, :cond_2

    const/4 v4, 0x1

    goto :goto_0

    :cond_2
    move v4, v2

    :goto_0
    invoke-static {p1, v4}, Lcom/igrs/igrsota/VersionHelper;->access$302(Lcom/igrs/igrsota/VersionHelper;Z)Z

    .line 159
    iget p1, p0, Lcom/igrs/igrsota/VersionHelper$2;->val$versionCode:I

    iget-object v4, p0, Lcom/igrs/igrsota/VersionHelper$2;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {v4}, Lcom/igrs/igrsota/VersionHelper;->access$100(Lcom/igrs/igrsota/VersionHelper;)Lcom/igrs/igrsota/entity/VersionData;

    move-result-object v4

    iget v4, v4, Lcom/igrs/igrsota/entity/VersionData;->versionCode:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    const-string v6, ""

    if-ge p1, v4, :cond_5

    :try_start_1
    const-string p1, "size"

    .line 161
    invoke-virtual {v3, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 162
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 163
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 164
    iget-object v0, p0, Lcom/igrs/igrsota/VersionHelper$2;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {p1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/igrs/igrsota/VersionHelper;->access$402(Lcom/igrs/igrsota/VersionHelper;D)D
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 168
    :catch_0
    :cond_3
    :try_start_2
    iget-object p1, p0, Lcom/igrs/igrsota/VersionHelper$2;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {p1}, Lcom/igrs/igrsota/VersionHelper;->access$300(Lcom/igrs/igrsota/VersionHelper;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 170
    iget-object p1, p0, Lcom/igrs/igrsota/VersionHelper$2;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {p1}, Lcom/igrs/igrsota/VersionHelper;->access$500(Lcom/igrs/igrsota/VersionHelper;)Ljava/lang/ref/WeakReference;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/Context;

    if-eqz p1, :cond_6

    .line 172
    iget-object p1, p0, Lcom/igrs/igrsota/VersionHelper$2;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {p1}, Lcom/igrs/igrsota/VersionHelper;->access$600(Lcom/igrs/igrsota/VersionHelper;)V

    goto :goto_1

    .line 175
    :cond_4
    iget-object p1, p0, Lcom/igrs/igrsota/VersionHelper$2;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {p1}, Lcom/igrs/igrsota/VersionHelper;->access$700(Lcom/igrs/igrsota/VersionHelper;)V

    goto :goto_1

    .line 178
    :cond_5
    iget-object p1, p0, Lcom/igrs/igrsota/VersionHelper$2;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {p1}, Lcom/igrs/igrsota/VersionHelper;->access$200(Lcom/igrs/igrsota/VersionHelper;)Lcom/igrs/igrsota/VersionHelper$VersionBack;

    move-result-object p1

    if-eqz p1, :cond_6

    iget-object p1, p0, Lcom/igrs/igrsota/VersionHelper$2;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {p1}, Lcom/igrs/igrsota/VersionHelper;->access$200(Lcom/igrs/igrsota/VersionHelper;)Lcom/igrs/igrsota/VersionHelper$VersionBack;

    move-result-object p1

    invoke-interface {p1, v2, v6}, Lcom/igrs/igrsota/VersionHelper$VersionBack;->versionCallback(ILjava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    :catch_1
    move-exception p1

    .line 183
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "e:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/igrsota/util/LogUtil;->e(Ljava/lang/String;)V

    .line 184
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 185
    iget-object p1, p0, Lcom/igrs/igrsota/VersionHelper$2;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {p1}, Lcom/igrs/igrsota/VersionHelper;->access$200(Lcom/igrs/igrsota/VersionHelper;)Lcom/igrs/igrsota/VersionHelper$VersionBack;

    move-result-object p1

    if-eqz p1, :cond_6

    .line 186
    iget-object p1, p0, Lcom/igrs/igrsota/VersionHelper$2;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {p1}, Lcom/igrs/igrsota/VersionHelper;->access$200(Lcom/igrs/igrsota/VersionHelper;)Lcom/igrs/igrsota/VersionHelper$VersionBack;

    move-result-object p1

    sget-object v0, Lcom/igrs/igrsota/VersionHelper;->application:Landroid/app/Application;

    sget v1, Lcom/igrs/igrsota/R$string;->new_version_info_error:I

    invoke-virtual {v0, v1}, Landroid/app/Application;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v5, v0}, Lcom/igrs/igrsota/VersionHelper$VersionBack;->versionCallback(ILjava/lang/String;)V

    :cond_6
    :goto_1
    return-void
.end method
