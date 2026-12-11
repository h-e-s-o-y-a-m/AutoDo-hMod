.class public final Lio/netty/handler/codec/mqtt/MqttProperties$UserProperty;
.super Lio/netty/handler/codec/mqtt/MqttProperties$MqttProperty;
.source "MqttProperties.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/netty/handler/codec/mqtt/MqttProperties;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "UserProperty"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/netty/handler/codec/mqtt/MqttProperties$MqttProperty<",
        "Lio/netty/handler/codec/mqtt/MqttProperties$StringPair;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 264
    sget-object v0, Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;->USER_PROPERTY:Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;

    invoke-static {v0}, Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;->access$000(Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;)I

    move-result v0

    new-instance v1, Lio/netty/handler/codec/mqtt/MqttProperties$StringPair;

    invoke-direct {v1, p1, p2}, Lio/netty/handler/codec/mqtt/MqttProperties$StringPair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v0, v1}, Lio/netty/handler/codec/mqtt/MqttProperties$MqttProperty;-><init>(ILjava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 269
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UserProperty("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lio/netty/handler/codec/mqtt/MqttProperties$UserProperty;->value:Ljava/lang/Object;

    check-cast v1, Lio/netty/handler/codec/mqtt/MqttProperties$StringPair;

    iget-object v1, v1, Lio/netty/handler/codec/mqtt/MqttProperties$StringPair;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lio/netty/handler/codec/mqtt/MqttProperties$UserProperty;->value:Ljava/lang/Object;

    check-cast v1, Lio/netty/handler/codec/mqtt/MqttProperties$StringPair;

    iget-object v1, v1, Lio/netty/handler/codec/mqtt/MqttProperties$StringPair;->value:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
