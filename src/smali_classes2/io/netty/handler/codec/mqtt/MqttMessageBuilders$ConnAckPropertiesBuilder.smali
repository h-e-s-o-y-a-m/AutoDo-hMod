.class public final Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;
.super Ljava/lang/Object;
.source "MqttMessageBuilders.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/netty/handler/codec/mqtt/MqttMessageBuilders;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ConnAckPropertiesBuilder"
.end annotation


# instance fields
.field private authenticationData:[B

.field private authenticationMethod:Ljava/lang/String;

.field private clientId:Ljava/lang/String;

.field private maximumPacketSize:Ljava/lang/Long;

.field private maximumQos:Ljava/lang/Byte;

.field private reasonString:Ljava/lang/String;

.field private receiveMaximum:I

.field private responseInformation:Ljava/lang/String;

.field private retain:Z

.field private serverKeepAlive:Ljava/lang/Integer;

.field private serverReference:Ljava/lang/String;

.field private sessionExpiryInterval:Ljava/lang/Long;

.field private sharedSubscriptionAvailable:Ljava/lang/Boolean;

.field private subscriptionIdentifiersAvailable:Ljava/lang/Boolean;

.field private topicAliasMaximum:I

.field private final userProperties:Lio/netty/handler/codec/mqtt/MqttProperties$UserProperties;

.field private wildcardSubscriptionAvailable:Ljava/lang/Boolean;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 350
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 359
    new-instance v0, Lio/netty/handler/codec/mqtt/MqttProperties$UserProperties;

    invoke-direct {v0}, Lio/netty/handler/codec/mqtt/MqttProperties$UserProperties;-><init>()V

    iput-object v0, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;->userProperties:Lio/netty/handler/codec/mqtt/MqttProperties$UserProperties;

    return-void
.end method


# virtual methods
.method public assignedClientId(Ljava/lang/String;)Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;
    .locals 0

    .line 461
    iput-object p1, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;->clientId:Ljava/lang/String;

    return-object p0
.end method

.method public authenticationData([B)Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;
    .locals 0

    .line 516
    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    iput-object p1, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;->authenticationData:[B

    return-object p0
.end method

.method public authenticationMethod(Ljava/lang/String;)Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;
    .locals 0

    .line 511
    iput-object p1, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;->authenticationMethod:Ljava/lang/String;

    return-object p0
.end method

.method public build()Lio/netty/handler/codec/mqtt/MqttProperties;
    .locals 4

    .line 370
    new-instance v0, Lio/netty/handler/codec/mqtt/MqttProperties;

    invoke-direct {v0}, Lio/netty/handler/codec/mqtt/MqttProperties;-><init>()V

    .line 371
    iget-object v1, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;->clientId:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 372
    new-instance v1, Lio/netty/handler/codec/mqtt/MqttProperties$StringProperty;

    sget-object v2, Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;->ASSIGNED_CLIENT_IDENTIFIER:Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;

    invoke-virtual {v2}, Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;->value()I

    move-result v2

    iget-object v3, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;->clientId:Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Lio/netty/handler/codec/mqtt/MqttProperties$StringProperty;-><init>(ILjava/lang/String;)V

    invoke-virtual {v0, v1}, Lio/netty/handler/codec/mqtt/MqttProperties;->add(Lio/netty/handler/codec/mqtt/MqttProperties$MqttProperty;)V

    .line 375
    :cond_0
    iget-object v1, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;->sessionExpiryInterval:Ljava/lang/Long;

    if-eqz v1, :cond_1

    .line 376
    new-instance v1, Lio/netty/handler/codec/mqtt/MqttProperties$IntegerProperty;

    sget-object v2, Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;->SESSION_EXPIRY_INTERVAL:Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;

    .line 377
    invoke-virtual {v2}, Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;->value()I

    move-result v2

    iget-object v3, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;->sessionExpiryInterval:Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->intValue()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lio/netty/handler/codec/mqtt/MqttProperties$IntegerProperty;-><init>(ILjava/lang/Integer;)V

    .line 376
    invoke-virtual {v0, v1}, Lio/netty/handler/codec/mqtt/MqttProperties;->add(Lio/netty/handler/codec/mqtt/MqttProperties$MqttProperty;)V

    .line 379
    :cond_1
    iget v1, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;->receiveMaximum:I

    if-lez v1, :cond_2

    .line 380
    new-instance v1, Lio/netty/handler/codec/mqtt/MqttProperties$IntegerProperty;

    sget-object v2, Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;->RECEIVE_MAXIMUM:Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;

    invoke-virtual {v2}, Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;->value()I

    move-result v2

    iget v3, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;->receiveMaximum:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lio/netty/handler/codec/mqtt/MqttProperties$IntegerProperty;-><init>(ILjava/lang/Integer;)V

    invoke-virtual {v0, v1}, Lio/netty/handler/codec/mqtt/MqttProperties;->add(Lio/netty/handler/codec/mqtt/MqttProperties$MqttProperty;)V

    .line 382
    :cond_2
    iget-object v1, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;->maximumQos:Ljava/lang/Byte;

    if-eqz v1, :cond_3

    .line 383
    new-instance v1, Lio/netty/handler/codec/mqtt/MqttProperties$IntegerProperty;

    sget-object v2, Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;->MAXIMUM_QOS:Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;

    invoke-virtual {v2}, Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;->value()I

    move-result v2

    iget v3, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;->receiveMaximum:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lio/netty/handler/codec/mqtt/MqttProperties$IntegerProperty;-><init>(ILjava/lang/Integer;)V

    invoke-virtual {v0, v1}, Lio/netty/handler/codec/mqtt/MqttProperties;->add(Lio/netty/handler/codec/mqtt/MqttProperties$MqttProperty;)V

    .line 385
    :cond_3
    new-instance v1, Lio/netty/handler/codec/mqtt/MqttProperties$IntegerProperty;

    sget-object v2, Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;->RETAIN_AVAILABLE:Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;

    invoke-virtual {v2}, Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;->value()I

    move-result v2

    iget-boolean v3, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;->retain:Z

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lio/netty/handler/codec/mqtt/MqttProperties$IntegerProperty;-><init>(ILjava/lang/Integer;)V

    invoke-virtual {v0, v1}, Lio/netty/handler/codec/mqtt/MqttProperties;->add(Lio/netty/handler/codec/mqtt/MqttProperties$MqttProperty;)V

    .line 386
    iget-object v1, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;->maximumPacketSize:Ljava/lang/Long;

    if-eqz v1, :cond_4

    .line 387
    new-instance v1, Lio/netty/handler/codec/mqtt/MqttProperties$IntegerProperty;

    sget-object v2, Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;->MAXIMUM_PACKET_SIZE:Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;

    invoke-virtual {v2}, Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;->value()I

    move-result v2

    iget-object v3, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;->maximumPacketSize:Ljava/lang/Long;

    .line 388
    invoke-virtual {v3}, Ljava/lang/Long;->intValue()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lio/netty/handler/codec/mqtt/MqttProperties$IntegerProperty;-><init>(ILjava/lang/Integer;)V

    .line 387
    invoke-virtual {v0, v1}, Lio/netty/handler/codec/mqtt/MqttProperties;->add(Lio/netty/handler/codec/mqtt/MqttProperties$MqttProperty;)V

    .line 390
    :cond_4
    new-instance v1, Lio/netty/handler/codec/mqtt/MqttProperties$IntegerProperty;

    sget-object v2, Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;->TOPIC_ALIAS_MAXIMUM:Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;

    invoke-virtual {v2}, Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;->value()I

    move-result v2

    iget v3, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;->topicAliasMaximum:I

    .line 391
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lio/netty/handler/codec/mqtt/MqttProperties$IntegerProperty;-><init>(ILjava/lang/Integer;)V

    .line 390
    invoke-virtual {v0, v1}, Lio/netty/handler/codec/mqtt/MqttProperties;->add(Lio/netty/handler/codec/mqtt/MqttProperties$MqttProperty;)V

    .line 392
    iget-object v1, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;->reasonString:Ljava/lang/String;

    if-eqz v1, :cond_5

    .line 393
    new-instance v1, Lio/netty/handler/codec/mqtt/MqttProperties$StringProperty;

    sget-object v2, Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;->REASON_STRING:Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;

    invoke-virtual {v2}, Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;->value()I

    move-result v2

    iget-object v3, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;->reasonString:Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Lio/netty/handler/codec/mqtt/MqttProperties$StringProperty;-><init>(ILjava/lang/String;)V

    invoke-virtual {v0, v1}, Lio/netty/handler/codec/mqtt/MqttProperties;->add(Lio/netty/handler/codec/mqtt/MqttProperties$MqttProperty;)V

    .line 395
    :cond_5
    iget-object v1, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;->userProperties:Lio/netty/handler/codec/mqtt/MqttProperties$UserProperties;

    invoke-virtual {v0, v1}, Lio/netty/handler/codec/mqtt/MqttProperties;->add(Lio/netty/handler/codec/mqtt/MqttProperties$MqttProperty;)V

    .line 396
    iget-object v1, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;->wildcardSubscriptionAvailable:Ljava/lang/Boolean;

    if-eqz v1, :cond_6

    .line 397
    new-instance v1, Lio/netty/handler/codec/mqtt/MqttProperties$IntegerProperty;

    sget-object v2, Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;->WILDCARD_SUBSCRIPTION_AVAILABLE:Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;

    invoke-virtual {v2}, Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;->value()I

    move-result v2

    iget-object v3, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;->wildcardSubscriptionAvailable:Ljava/lang/Boolean;

    .line 398
    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lio/netty/handler/codec/mqtt/MqttProperties$IntegerProperty;-><init>(ILjava/lang/Integer;)V

    .line 397
    invoke-virtual {v0, v1}, Lio/netty/handler/codec/mqtt/MqttProperties;->add(Lio/netty/handler/codec/mqtt/MqttProperties$MqttProperty;)V

    .line 400
    :cond_6
    iget-object v1, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;->subscriptionIdentifiersAvailable:Ljava/lang/Boolean;

    if-eqz v1, :cond_7

    .line 401
    new-instance v1, Lio/netty/handler/codec/mqtt/MqttProperties$IntegerProperty;

    sget-object v2, Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;->SUBSCRIPTION_IDENTIFIER_AVAILABLE:Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;

    invoke-virtual {v2}, Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;->value()I

    move-result v2

    iget-object v3, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;->subscriptionIdentifiersAvailable:Ljava/lang/Boolean;

    .line 402
    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lio/netty/handler/codec/mqtt/MqttProperties$IntegerProperty;-><init>(ILjava/lang/Integer;)V

    .line 401
    invoke-virtual {v0, v1}, Lio/netty/handler/codec/mqtt/MqttProperties;->add(Lio/netty/handler/codec/mqtt/MqttProperties$MqttProperty;)V

    .line 404
    :cond_7
    iget-object v1, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;->sharedSubscriptionAvailable:Ljava/lang/Boolean;

    if-eqz v1, :cond_8

    .line 405
    new-instance v1, Lio/netty/handler/codec/mqtt/MqttProperties$IntegerProperty;

    sget-object v2, Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;->SHARED_SUBSCRIPTION_AVAILABLE:Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;

    invoke-virtual {v2}, Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;->value()I

    move-result v2

    iget-object v3, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;->sharedSubscriptionAvailable:Ljava/lang/Boolean;

    .line 406
    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lio/netty/handler/codec/mqtt/MqttProperties$IntegerProperty;-><init>(ILjava/lang/Integer;)V

    .line 405
    invoke-virtual {v0, v1}, Lio/netty/handler/codec/mqtt/MqttProperties;->add(Lio/netty/handler/codec/mqtt/MqttProperties$MqttProperty;)V

    .line 408
    :cond_8
    iget-object v1, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;->serverKeepAlive:Ljava/lang/Integer;

    if-eqz v1, :cond_9

    .line 409
    new-instance v1, Lio/netty/handler/codec/mqtt/MqttProperties$IntegerProperty;

    sget-object v2, Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;->SERVER_KEEP_ALIVE:Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;

    invoke-virtual {v2}, Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;->value()I

    move-result v2

    iget-object v3, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;->serverKeepAlive:Ljava/lang/Integer;

    invoke-direct {v1, v2, v3}, Lio/netty/handler/codec/mqtt/MqttProperties$IntegerProperty;-><init>(ILjava/lang/Integer;)V

    invoke-virtual {v0, v1}, Lio/netty/handler/codec/mqtt/MqttProperties;->add(Lio/netty/handler/codec/mqtt/MqttProperties$MqttProperty;)V

    .line 412
    :cond_9
    iget-object v1, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;->responseInformation:Ljava/lang/String;

    if-eqz v1, :cond_a

    .line 413
    new-instance v1, Lio/netty/handler/codec/mqtt/MqttProperties$StringProperty;

    sget-object v2, Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;->RESPONSE_INFORMATION:Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;

    invoke-virtual {v2}, Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;->value()I

    move-result v2

    iget-object v3, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;->responseInformation:Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Lio/netty/handler/codec/mqtt/MqttProperties$StringProperty;-><init>(ILjava/lang/String;)V

    invoke-virtual {v0, v1}, Lio/netty/handler/codec/mqtt/MqttProperties;->add(Lio/netty/handler/codec/mqtt/MqttProperties$MqttProperty;)V

    .line 416
    :cond_a
    iget-object v1, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;->serverReference:Ljava/lang/String;

    if-eqz v1, :cond_b

    .line 417
    new-instance v1, Lio/netty/handler/codec/mqtt/MqttProperties$StringProperty;

    sget-object v2, Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;->SERVER_REFERENCE:Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;

    invoke-virtual {v2}, Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;->value()I

    move-result v2

    iget-object v3, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;->serverReference:Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Lio/netty/handler/codec/mqtt/MqttProperties$StringProperty;-><init>(ILjava/lang/String;)V

    invoke-virtual {v0, v1}, Lio/netty/handler/codec/mqtt/MqttProperties;->add(Lio/netty/handler/codec/mqtt/MqttProperties$MqttProperty;)V

    .line 420
    :cond_b
    iget-object v1, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;->authenticationMethod:Ljava/lang/String;

    if-eqz v1, :cond_c

    .line 421
    new-instance v1, Lio/netty/handler/codec/mqtt/MqttProperties$StringProperty;

    sget-object v2, Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;->AUTHENTICATION_METHOD:Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;

    invoke-virtual {v2}, Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;->value()I

    move-result v2

    iget-object v3, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;->authenticationMethod:Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Lio/netty/handler/codec/mqtt/MqttProperties$StringProperty;-><init>(ILjava/lang/String;)V

    invoke-virtual {v0, v1}, Lio/netty/handler/codec/mqtt/MqttProperties;->add(Lio/netty/handler/codec/mqtt/MqttProperties$MqttProperty;)V

    .line 424
    :cond_c
    iget-object v1, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;->authenticationData:[B

    if-eqz v1, :cond_d

    .line 425
    new-instance v1, Lio/netty/handler/codec/mqtt/MqttProperties$BinaryProperty;

    sget-object v2, Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;->AUTHENTICATION_DATA:Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;

    invoke-virtual {v2}, Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;->value()I

    move-result v2

    iget-object v3, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;->authenticationData:[B

    invoke-direct {v1, v2, v3}, Lio/netty/handler/codec/mqtt/MqttProperties$BinaryProperty;-><init>(I[B)V

    invoke-virtual {v0, v1}, Lio/netty/handler/codec/mqtt/MqttProperties;->add(Lio/netty/handler/codec/mqtt/MqttProperties$MqttProperty;)V

    :cond_d
    return-object v0
.end method

.method public maximumPacketSize(J)Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;
    .locals 1

    const-string v0, "size"

    .line 456
    invoke-static {p1, p2, v0}, Lio/netty/util/internal/ObjectUtil;->checkPositive(JLjava/lang/String;)J

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    iput-object p1, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;->maximumPacketSize:Ljava/lang/Long;

    return-object p0
.end method

.method public maximumQos(B)Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;
    .locals 1

    if-eqz p1, :cond_1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    goto :goto_0

    .line 444
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "maximum QoS property could be 0 or 1"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 446
    :cond_1
    :goto_0
    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    iput-object p1, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;->maximumQos:Ljava/lang/Byte;

    return-object p0
.end method

.method public reasonString(Ljava/lang/String;)Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;
    .locals 0

    .line 471
    iput-object p1, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;->reasonString:Ljava/lang/String;

    return-object p0
.end method

.method public receiveMaximum(I)Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;
    .locals 1

    const-string v0, "value"

    .line 438
    invoke-static {p1, v0}, Lio/netty/util/internal/ObjectUtil;->checkPositive(ILjava/lang/String;)I

    move-result p1

    iput p1, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;->receiveMaximum:I

    return-object p0
.end method

.method public responseInformation(Ljava/lang/String;)Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;
    .locals 0

    .line 501
    iput-object p1, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;->responseInformation:Ljava/lang/String;

    return-object p0
.end method

.method public retainAvailable(Z)Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;
    .locals 0

    .line 451
    iput-boolean p1, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;->retain:Z

    return-object p0
.end method

.method public serverKeepAlive(I)Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;
    .locals 0

    .line 496
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;->serverKeepAlive:Ljava/lang/Integer;

    return-object p0
.end method

.method public serverReference(Ljava/lang/String;)Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;
    .locals 0

    .line 506
    iput-object p1, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;->serverReference:Ljava/lang/String;

    return-object p0
.end method

.method public sessionExpiryInterval(J)Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;
    .locals 0

    .line 433
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    iput-object p1, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;->sessionExpiryInterval:Ljava/lang/Long;

    return-object p0
.end method

.method public sharedSubscriptionAvailable(Z)Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;
    .locals 0

    .line 491
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;->sharedSubscriptionAvailable:Ljava/lang/Boolean;

    return-object p0
.end method

.method public subscriptionIdentifiersAvailable(Z)Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;
    .locals 0

    .line 486
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;->subscriptionIdentifiersAvailable:Ljava/lang/Boolean;

    return-object p0
.end method

.method public topicAliasMaximum(I)Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;
    .locals 0

    .line 466
    iput p1, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;->topicAliasMaximum:I

    return-object p0
.end method

.method public userProperty(Ljava/lang/String;Ljava/lang/String;)Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;
    .locals 1

    .line 476
    iget-object v0, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;->userProperties:Lio/netty/handler/codec/mqtt/MqttProperties$UserProperties;

    invoke-virtual {v0, p1, p2}, Lio/netty/handler/codec/mqtt/MqttProperties$UserProperties;->add(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public wildcardSubscriptionAvailable(Z)Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;
    .locals 0

    .line 481
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Lio/netty/handler/codec/mqtt/MqttMessageBuilders$ConnAckPropertiesBuilder;->wildcardSubscriptionAvailable:Ljava/lang/Boolean;

    return-object p0
.end method
