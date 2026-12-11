.class public final Lio/netty/handler/codec/mqtt/MqttProperties$UserProperties;
.super Lio/netty/handler/codec/mqtt/MqttProperties$MqttProperty;
.source "MqttProperties.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/netty/handler/codec/mqtt/MqttProperties;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "UserProperties"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/netty/handler/codec/mqtt/MqttProperties$MqttProperty<",
        "Ljava/util/List<",
        "Lio/netty/handler/codec/mqtt/MqttProperties$StringPair;",
        ">;>;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 217
    sget-object v0, Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;->USER_PROPERTY:Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;

    invoke-static {v0}, Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;->access$000(Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;)I

    move-result v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {p0, v0, v1}, Lio/netty/handler/codec/mqtt/MqttProperties$MqttProperty;-><init>(ILjava/lang/Object;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/Collection;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lio/netty/handler/codec/mqtt/MqttProperties$StringPair;",
            ">;)V"
        }
    .end annotation

    .line 226
    invoke-direct {p0}, Lio/netty/handler/codec/mqtt/MqttProperties$UserProperties;-><init>()V

    .line 227
    iget-object v0, p0, Lio/netty/handler/codec/mqtt/MqttProperties$UserProperties;->value:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method static synthetic access$100(Ljava/util/Collection;)Lio/netty/handler/codec/mqtt/MqttProperties$UserProperties;
    .locals 0

    .line 215
    invoke-static {p0}, Lio/netty/handler/codec/mqtt/MqttProperties$UserProperties;->fromUserPropertyCollection(Ljava/util/Collection;)Lio/netty/handler/codec/mqtt/MqttProperties$UserProperties;

    move-result-object p0

    return-object p0
.end method

.method private static fromUserPropertyCollection(Ljava/util/Collection;)Lio/netty/handler/codec/mqtt/MqttProperties$UserProperties;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lio/netty/handler/codec/mqtt/MqttProperties$UserProperty;",
            ">;)",
            "Lio/netty/handler/codec/mqtt/MqttProperties$UserProperties;"
        }
    .end annotation

    .line 231
    new-instance v0, Lio/netty/handler/codec/mqtt/MqttProperties$UserProperties;

    invoke-direct {v0}, Lio/netty/handler/codec/mqtt/MqttProperties$UserProperties;-><init>()V

    .line 232
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/netty/handler/codec/mqtt/MqttProperties$UserProperty;

    .line 233
    new-instance v2, Lio/netty/handler/codec/mqtt/MqttProperties$StringPair;

    iget-object v3, v1, Lio/netty/handler/codec/mqtt/MqttProperties$UserProperty;->value:Ljava/lang/Object;

    check-cast v3, Lio/netty/handler/codec/mqtt/MqttProperties$StringPair;

    iget-object v3, v3, Lio/netty/handler/codec/mqtt/MqttProperties$StringPair;->key:Ljava/lang/String;

    iget-object v1, v1, Lio/netty/handler/codec/mqtt/MqttProperties$UserProperty;->value:Ljava/lang/Object;

    check-cast v1, Lio/netty/handler/codec/mqtt/MqttProperties$StringPair;

    iget-object v1, v1, Lio/netty/handler/codec/mqtt/MqttProperties$StringPair;->value:Ljava/lang/String;

    invoke-direct {v2, v3, v1}, Lio/netty/handler/codec/mqtt/MqttProperties$StringPair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Lio/netty/handler/codec/mqtt/MqttProperties$UserProperties;->add(Lio/netty/handler/codec/mqtt/MqttProperties$StringPair;)V

    goto :goto_0

    :cond_0
    return-object v0
.end method


# virtual methods
.method public add(Lio/netty/handler/codec/mqtt/MqttProperties$StringPair;)V
    .locals 1

    .line 239
    iget-object v0, p0, Lio/netty/handler/codec/mqtt/MqttProperties$UserProperties;->value:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public add(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 243
    iget-object v0, p0, Lio/netty/handler/codec/mqtt/MqttProperties$UserProperties;->value:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    new-instance v1, Lio/netty/handler/codec/mqtt/MqttProperties$StringPair;

    invoke-direct {v1, p1, p2}, Lio/netty/handler/codec/mqtt/MqttProperties$StringPair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    .line 248
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UserProperties("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 250
    iget-object v1, p0, Lio/netty/handler/codec/mqtt/MqttProperties$UserProperties;->value:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/netty/handler/codec/mqtt/MqttProperties$StringPair;

    if-nez v2, :cond_0

    const-string v2, ", "

    .line 252
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 254
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, v3, Lio/netty/handler/codec/mqtt/MqttProperties$StringPair;->key:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "->"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v3, Lio/netty/handler/codec/mqtt/MqttProperties$StringPair;->value:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x0

    goto :goto_0

    :cond_1
    const-string v1, ")"

    .line 257
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 258
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
