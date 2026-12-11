.class public final Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckBuilder;
.super Ljava/lang/Object;
.source "MqttMessageBuilders.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/netty/handler/codec/mqtt/MqttMessageBuilders;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ConnAckBuilder"
.end annotation


# instance fields
.field private properties:Lio/netty/handler/codec/mqtt/MqttProperties;

.field private propsBuilder:Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;

.field private returnCode:Lio/netty/handler/codec/mqtt/MqttConnectReturnCode;

.field private sessionPresent:Z


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 312
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 309
    sget-object v0, Lio/netty/handler/codec/mqtt/MqttProperties;->NO_PROPERTIES:Lio/netty/handler/codec/mqtt/MqttProperties;

    iput-object v0, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckBuilder;->properties:Lio/netty/handler/codec/mqtt/MqttProperties;

    return-void
.end method

.method synthetic constructor <init>(Lio/netty/handler/codec/mqtt/MqttMessageBuilders$1;)V
    .locals 0

    .line 305
    invoke-direct {p0}, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckBuilder;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lio/netty/handler/codec/mqtt/MqttConnAckMessage;
    .locals 7

    .line 339
    iget-object v0, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckBuilder;->propsBuilder:Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;

    if-eqz v0, :cond_0

    .line 340
    invoke-virtual {v0}, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;->build()Lio/netty/handler/codec/mqtt/MqttProperties;

    move-result-object v0

    iput-object v0, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckBuilder;->properties:Lio/netty/handler/codec/mqtt/MqttProperties;

    .line 342
    :cond_0
    new-instance v0, Lio/netty/handler/codec/mqtt/MqttFixedHeader;

    sget-object v2, Lio/netty/handler/codec/mqtt/MqttMessageType;->CONNACK:Lio/netty/handler/codec/mqtt/MqttMessageType;

    const/4 v3, 0x0

    sget-object v4, Lio/netty/handler/codec/mqtt/MqttQoS;->AT_MOST_ONCE:Lio/netty/handler/codec/mqtt/MqttQoS;

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lio/netty/handler/codec/mqtt/MqttFixedHeader;-><init>(Lio/netty/handler/codec/mqtt/MqttMessageType;ZLio/netty/handler/codec/mqtt/MqttQoS;ZI)V

    .line 344
    new-instance v1, Lio/netty/handler/codec/mqtt/MqttConnAckVariableHeader;

    iget-object v2, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckBuilder;->returnCode:Lio/netty/handler/codec/mqtt/MqttConnectReturnCode;

    iget-boolean v3, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckBuilder;->sessionPresent:Z

    iget-object v4, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckBuilder;->properties:Lio/netty/handler/codec/mqtt/MqttProperties;

    invoke-direct {v1, v2, v3, v4}, Lio/netty/handler/codec/mqtt/MqttConnAckVariableHeader;-><init>(Lio/netty/handler/codec/mqtt/MqttConnectReturnCode;ZLio/netty/handler/codec/mqtt/MqttProperties;)V

    .line 346
    new-instance v2, Lio/netty/handler/codec/mqtt/MqttConnAckMessage;

    invoke-direct {v2, v0, v1}, Lio/netty/handler/codec/mqtt/MqttConnAckMessage;-><init>(Lio/netty/handler/codec/mqtt/MqttFixedHeader;Lio/netty/handler/codec/mqtt/MqttConnAckVariableHeader;)V

    return-object v2
.end method

.method public properties(Lio/netty/handler/codec/mqtt/MqttMessageBuilders$PropertiesInitializer;)Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckBuilder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/netty/handler/codec/mqtt/MqttMessageBuilders$PropertiesInitializer<",
            "Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;",
            ">;)",
            "Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckBuilder;"
        }
    .end annotation

    .line 331
    iget-object v0, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckBuilder;->propsBuilder:Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;

    if-nez v0, :cond_0

    .line 332
    new-instance v0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;

    invoke-direct {v0}, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;-><init>()V

    iput-object v0, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckBuilder;->propsBuilder:Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;

    .line 334
    :cond_0
    iget-object v0, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckBuilder;->propsBuilder:Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;

    invoke-interface {p1, v0}, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$PropertiesInitializer;->apply(Ljava/lang/Object;)V

    return-object p0
.end method

.method public properties(Lio/netty/handler/codec/mqtt/MqttProperties;)Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckBuilder;
    .locals 0

    .line 326
    iput-object p1, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckBuilder;->properties:Lio/netty/handler/codec/mqtt/MqttProperties;

    return-object p0
.end method

.method public returnCode(Lio/netty/handler/codec/mqtt/MqttConnectReturnCode;)Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckBuilder;
    .locals 0

    .line 316
    iput-object p1, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckBuilder;->returnCode:Lio/netty/handler/codec/mqtt/MqttConnectReturnCode;

    return-object p0
.end method

.method public sessionPresent(Z)Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckBuilder;
    .locals 0

    .line 321
    iput-boolean p1, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckBuilder;->sessionPresent:Z

    return-object p0
.end method
