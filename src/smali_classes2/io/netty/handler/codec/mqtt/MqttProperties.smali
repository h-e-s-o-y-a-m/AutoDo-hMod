.class public final Lio/netty/handler/codec/mqtt/MqttProperties;
.super Ljava/lang/Object;
.source "MqttProperties.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/netty/handler/codec/mqtt/MqttProperties$BinaryProperty;,
        Lio/netty/handler/codec/mqtt/MqttProperties$UserProperty;,
        Lio/netty/handler/codec/mqtt/MqttProperties$UserProperties;,
        Lio/netty/handler/codec/mqtt/MqttProperties$StringPair;,
        Lio/netty/handler/codec/mqtt/MqttProperties$StringProperty;,
        Lio/netty/handler/codec/mqtt/MqttProperties$IntegerProperty;,
        Lio/netty/handler/codec/mqtt/MqttProperties$MqttProperty;,
        Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;
    }
.end annotation


# static fields
.field public static final NO_PROPERTIES:Lio/netty/handler/codec/mqtt/MqttProperties;


# instance fields
.field private final canModify:Z

.field private props:Lio/netty/util/collection/IntObjectHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/netty/util/collection/IntObjectHashMap<",
            "Lio/netty/handler/codec/mqtt/MqttProperties$MqttProperty;",
            ">;"
        }
    .end annotation
.end field

.field private subscriptionIds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/netty/handler/codec/mqtt/MqttProperties$IntegerProperty;",
            ">;"
        }
    .end annotation
.end field

.field private userProperties:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/netty/handler/codec/mqtt/MqttProperties$UserProperty;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 103
    new-instance v0, Lio/netty/handler/codec/mqtt/MqttProperties;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lio/netty/handler/codec/mqtt/MqttProperties;-><init>(Z)V

    sput-object v0, Lio/netty/handler/codec/mqtt/MqttProperties;->NO_PROPERTIES:Lio/netty/handler/codec/mqtt/MqttProperties;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x1

    .line 286
    invoke-direct {p0, v0}, Lio/netty/handler/codec/mqtt/MqttProperties;-><init>(Z)V

    return-void
.end method

.method private constructor <init>(Z)V
    .locals 0

    .line 289
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 290
    iput-boolean p1, p0, Lio/netty/handler/codec/mqtt/MqttProperties;->canModify:Z

    return-void
.end method

.method static withEmptyDefaults(Lio/netty/handler/codec/mqtt/MqttProperties;)Lio/netty/handler/codec/mqtt/MqttProperties;
    .locals 0

    if-nez p0, :cond_0

    .line 107
    sget-object p0, Lio/netty/handler/codec/mqtt/MqttProperties;->NO_PROPERTIES:Lio/netty/handler/codec/mqtt/MqttProperties;

    :cond_0
    return-object p0
.end method


# virtual methods
.method public add(Lio/netty/handler/codec/mqtt/MqttProperties$MqttProperty;)V
    .locals 4

    .line 299
    iget-boolean v0, p0, Lio/netty/handler/codec/mqtt/MqttProperties;->canModify:Z

    if-eqz v0, :cond_9

    .line 302
    iget-object v0, p0, Lio/netty/handler/codec/mqtt/MqttProperties;->props:Lio/netty/util/collection/IntObjectHashMap;

    .line 303
    iget v1, p1, Lio/netty/handler/codec/mqtt/MqttProperties$MqttProperty;->propertyId:I

    sget-object v2, Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;->USER_PROPERTY:Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;

    invoke-static {v2}, Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;->access$000(Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;)I

    move-result v2

    const/4 v3, 0x1

    if-ne v1, v2, :cond_3

    .line 304
    iget-object v0, p0, Lio/netty/handler/codec/mqtt/MqttProperties;->userProperties:Ljava/util/List;

    if-nez v0, :cond_0

    .line 306
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 307
    iput-object v0, p0, Lio/netty/handler/codec/mqtt/MqttProperties;->userProperties:Ljava/util/List;

    .line 309
    :cond_0
    instance-of v1, p1, Lio/netty/handler/codec/mqtt/MqttProperties$UserProperty;

    if-eqz v1, :cond_1

    .line 310
    check-cast p1, Lio/netty/handler/codec/mqtt/MqttProperties$UserProperty;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 311
    :cond_1
    instance-of v1, p1, Lio/netty/handler/codec/mqtt/MqttProperties$UserProperties;

    if-eqz v1, :cond_2

    .line 312
    check-cast p1, Lio/netty/handler/codec/mqtt/MqttProperties$UserProperties;

    iget-object p1, p1, Lio/netty/handler/codec/mqtt/MqttProperties$UserProperties;->value:Ljava/lang/Object;

    check-cast p1, Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/netty/handler/codec/mqtt/MqttProperties$StringPair;

    .line 313
    new-instance v2, Lio/netty/handler/codec/mqtt/MqttProperties$UserProperty;

    iget-object v3, v1, Lio/netty/handler/codec/mqtt/MqttProperties$StringPair;->key:Ljava/lang/String;

    iget-object v1, v1, Lio/netty/handler/codec/mqtt/MqttProperties$StringPair;->value:Ljava/lang/String;

    invoke-direct {v2, v3, v1}, Lio/netty/handler/codec/mqtt/MqttProperties$UserProperty;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 316
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "User property must be of UserProperty or UserProperties type"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 318
    :cond_3
    iget v1, p1, Lio/netty/handler/codec/mqtt/MqttProperties$MqttProperty;->propertyId:I

    sget-object v2, Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;->SUBSCRIPTION_IDENTIFIER:Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;

    invoke-static {v2}, Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;->access$000(Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;)I

    move-result v2

    if-ne v1, v2, :cond_6

    .line 319
    iget-object v0, p0, Lio/netty/handler/codec/mqtt/MqttProperties;->subscriptionIds:Ljava/util/List;

    if-nez v0, :cond_4

    .line 321
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 322
    iput-object v0, p0, Lio/netty/handler/codec/mqtt/MqttProperties;->subscriptionIds:Ljava/util/List;

    .line 324
    :cond_4
    instance-of v1, p1, Lio/netty/handler/codec/mqtt/MqttProperties$IntegerProperty;

    if-eqz v1, :cond_5

    .line 325
    check-cast p1, Lio/netty/handler/codec/mqtt/MqttProperties$IntegerProperty;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 327
    :cond_5
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Subscription ID must be an integer property"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_6
    if-nez v0, :cond_7

    .line 331
    new-instance v0, Lio/netty/util/collection/IntObjectHashMap;

    invoke-direct {v0}, Lio/netty/util/collection/IntObjectHashMap;-><init>()V

    .line 332
    iput-object v0, p0, Lio/netty/handler/codec/mqtt/MqttProperties;->props:Lio/netty/util/collection/IntObjectHashMap;

    .line 334
    :cond_7
    iget v1, p1, Lio/netty/handler/codec/mqtt/MqttProperties$MqttProperty;->propertyId:I

    invoke-virtual {v0, v1, p1}, Lio/netty/util/collection/IntObjectHashMap;->put(ILjava/lang/Object;)Ljava/lang/Object;

    :cond_8
    :goto_1
    return-void

    .line 300
    :cond_9
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "adding property isn\'t allowed"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getProperties(I)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "+",
            "Lio/netty/handler/codec/mqtt/MqttProperties$MqttProperty;",
            ">;"
        }
    .end annotation

    .line 403
    sget-object v0, Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;->USER_PROPERTY:Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;

    invoke-static {v0}, Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;->access$000(Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;)I

    move-result v0

    if-ne p1, v0, :cond_1

    .line 404
    iget-object p1, p0, Lio/netty/handler/codec/mqtt/MqttProperties;->userProperties:Ljava/util/List;

    if-nez p1, :cond_0

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    :cond_0
    return-object p1

    .line 406
    :cond_1
    sget-object v0, Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;->SUBSCRIPTION_IDENTIFIER:Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;

    invoke-static {v0}, Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;->access$000(Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;)I

    move-result v0

    if-ne p1, v0, :cond_3

    .line 407
    iget-object p1, p0, Lio/netty/handler/codec/mqtt/MqttProperties;->subscriptionIds:Ljava/util/List;

    if-nez p1, :cond_2

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    :cond_2
    return-object p1

    .line 409
    :cond_3
    iget-object v0, p0, Lio/netty/handler/codec/mqtt/MqttProperties;->props:Lio/netty/util/collection/IntObjectHashMap;

    if-eqz v0, :cond_5

    .line 410
    invoke-virtual {v0, p1}, Lio/netty/util/collection/IntObjectHashMap;->containsKey(I)Z

    move-result v1

    if-nez v1, :cond_4

    goto :goto_0

    .line 412
    :cond_4
    invoke-virtual {v0, p1}, Lio/netty/util/collection/IntObjectHashMap;->get(I)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    goto :goto_1

    .line 411
    :cond_5
    :goto_0
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    :goto_1
    return-object p1
.end method

.method public getProperty(I)Lio/netty/handler/codec/mqtt/MqttProperties$MqttProperty;
    .locals 2

    .line 375
    sget-object v0, Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;->USER_PROPERTY:Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;

    invoke-static {v0}, Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;->access$000(Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;)I

    move-result v0

    const/4 v1, 0x0

    if-ne p1, v0, :cond_1

    .line 377
    iget-object p1, p0, Lio/netty/handler/codec/mqtt/MqttProperties;->userProperties:Ljava/util/List;

    if-nez p1, :cond_0

    return-object v1

    .line 381
    :cond_0
    invoke-static {p1}, Lio/netty/handler/codec/mqtt/MqttProperties$UserProperties;->access$100(Ljava/util/Collection;)Lio/netty/handler/codec/mqtt/MqttProperties$UserProperties;

    move-result-object p1

    return-object p1

    .line 383
    :cond_1
    sget-object v0, Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;->SUBSCRIPTION_IDENTIFIER:Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;

    invoke-static {v0}, Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;->access$000(Lio/netty/handler/codec/mqtt/MqttProperties$MqttPropertyType;)I

    move-result v0

    if-ne p1, v0, :cond_4

    .line 384
    iget-object p1, p0, Lio/netty/handler/codec/mqtt/MqttProperties;->subscriptionIds:Ljava/util/List;

    if-eqz p1, :cond_3

    .line 385
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    .line 388
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/netty/handler/codec/mqtt/MqttProperties$MqttProperty;

    return-object p1

    :cond_3
    :goto_0
    return-object v1

    .line 390
    :cond_4
    iget-object v0, p0, Lio/netty/handler/codec/mqtt/MqttProperties;->props:Lio/netty/util/collection/IntObjectHashMap;

    if-nez v0, :cond_5

    goto :goto_1

    .line 391
    :cond_5
    invoke-virtual {v0, p1}, Lio/netty/util/collection/IntObjectHashMap;->get(I)Ljava/lang/Object;

    move-result-object p1

    move-object v1, p1

    check-cast v1, Lio/netty/handler/codec/mqtt/MqttProperties$MqttProperty;

    :goto_1
    return-object v1
.end method

.method public isEmpty()Z
    .locals 1

    .line 363
    iget-object v0, p0, Lio/netty/handler/codec/mqtt/MqttProperties;->props:Lio/netty/util/collection/IntObjectHashMap;

    if-eqz v0, :cond_1

    .line 364
    invoke-virtual {v0}, Lio/netty/util/collection/IntObjectHashMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public listAll()Ljava/util/Collection;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "+",
            "Lio/netty/handler/codec/mqtt/MqttProperties$MqttProperty;",
            ">;"
        }
    .end annotation

    .line 339
    iget-object v0, p0, Lio/netty/handler/codec/mqtt/MqttProperties;->props:Lio/netty/util/collection/IntObjectHashMap;

    if-nez v0, :cond_0

    .line 340
    iget-object v1, p0, Lio/netty/handler/codec/mqtt/MqttProperties;->subscriptionIds:Ljava/util/List;

    if-nez v1, :cond_0

    iget-object v1, p0, Lio/netty/handler/codec/mqtt/MqttProperties;->userProperties:Ljava/util/List;

    if-nez v1, :cond_0

    .line 341
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 343
    :cond_0
    iget-object v1, p0, Lio/netty/handler/codec/mqtt/MqttProperties;->subscriptionIds:Ljava/util/List;

    if-nez v1, :cond_1

    iget-object v2, p0, Lio/netty/handler/codec/mqtt/MqttProperties;->userProperties:Ljava/util/List;

    if-nez v2, :cond_1

    .line 344
    invoke-virtual {v0}, Lio/netty/util/collection/IntObjectHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    return-object v0

    :cond_1
    if-nez v0, :cond_2

    .line 346
    iget-object v2, p0, Lio/netty/handler/codec/mqtt/MqttProperties;->userProperties:Ljava/util/List;

    if-nez v2, :cond_2

    return-object v1

    .line 349
    :cond_2
    new-instance v1, Ljava/util/ArrayList;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lio/netty/util/collection/IntObjectHashMap;->size()I

    move-result v2

    goto :goto_0

    :cond_3
    const/4 v2, 0x1

    :goto_0
    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    if-eqz v0, :cond_4

    .line 351
    invoke-virtual {v0}, Lio/netty/util/collection/IntObjectHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 353
    :cond_4
    iget-object v0, p0, Lio/netty/handler/codec/mqtt/MqttProperties;->subscriptionIds:Ljava/util/List;

    if-eqz v0, :cond_5

    .line 354
    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 356
    :cond_5
    iget-object v0, p0, Lio/netty/handler/codec/mqtt/MqttProperties;->userProperties:Ljava/util/List;

    if-eqz v0, :cond_6

    .line 357
    invoke-static {v0}, Lio/netty/handler/codec/mqtt/MqttProperties$UserProperties;->access$100(Ljava/util/Collection;)Lio/netty/handler/codec/mqtt/MqttProperties$UserProperties;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_6
    return-object v1
.end method
