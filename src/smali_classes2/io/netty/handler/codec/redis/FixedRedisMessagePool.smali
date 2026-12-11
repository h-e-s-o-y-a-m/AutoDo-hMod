.class public final Lio/netty/handler/codec/redis/FixedRedisMessagePool;
.super Ljava/lang/Object;
.source "FixedRedisMessagePool.java"

# interfaces
.implements Lio/netty/handler/codec/redis/RedisMessagePool;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;,
        Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisReplyKey;
    }
.end annotation


# static fields
.field public static final INSTANCE:Lio/netty/handler/codec/redis/FixedRedisMessagePool;

.field private static final MAX_CACHED_INTEGER_NUMBER:J = 0x80L

.field private static final MIN_CACHED_INTEGER_NUMBER:J = -0x1L

.field private static final SIZE_CACHED_INTEGER_NUMBER:I = 0x81


# instance fields
.field private final byteBufToErrors:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lio/netty/buffer/ByteBuf;",
            "Lio/netty/handler/codec/redis/ErrorRedisMessage;",
            ">;"
        }
    .end annotation
.end field

.field private final byteBufToIntegers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lio/netty/buffer/ByteBuf;",
            "Lio/netty/handler/codec/redis/IntegerRedisMessage;",
            ">;"
        }
    .end annotation
.end field

.field private final byteBufToSimpleStrings:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lio/netty/buffer/ByteBuf;",
            "Lio/netty/handler/codec/redis/SimpleStringRedisMessage;",
            ">;"
        }
    .end annotation
.end field

.field private final keyToErrors:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;",
            "Lio/netty/handler/codec/redis/ErrorRedisMessage;",
            ">;"
        }
    .end annotation
.end field

.field private final keyToSimpleStrings:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisReplyKey;",
            "Lio/netty/handler/codec/redis/SimpleStringRedisMessage;",
            ">;"
        }
    .end annotation
.end field

.field private final longToByteBufs:Lio/netty/util/collection/LongObjectMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/netty/util/collection/LongObjectMap<",
            "[B>;"
        }
    .end annotation
.end field

.field private final longToIntegers:Lio/netty/util/collection/LongObjectMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/netty/util/collection/LongObjectMap<",
            "Lio/netty/handler/codec/redis/IntegerRedisMessage;",
            ">;"
        }
    .end annotation
.end field

.field private final stringToErrors:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lio/netty/handler/codec/redis/ErrorRedisMessage;",
            ">;"
        }
    .end annotation
.end field

.field private final stringToSimpleStrings:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lio/netty/handler/codec/redis/SimpleStringRedisMessage;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 80
    new-instance v0, Lio/netty/handler/codec/redis/FixedRedisMessagePool;

    invoke-direct {v0}, Lio/netty/handler/codec/redis/FixedRedisMessagePool;-><init>()V

    sput-object v0, Lio/netty/handler/codec/redis/FixedRedisMessagePool;->INSTANCE:Lio/netty/handler/codec/redis/FixedRedisMessagePool;

    return-void
.end method

.method private constructor <init>()V
    .locals 11

    .line 96
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 97
    new-instance v0, Ljava/util/HashMap;

    invoke-static {}, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisReplyKey;->values()[Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisReplyKey;

    move-result-object v1

    array-length v1, v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2}, Ljava/util/HashMap;-><init>(IF)V

    iput-object v0, p0, Lio/netty/handler/codec/redis/FixedRedisMessagePool;->keyToSimpleStrings:Ljava/util/Map;

    .line 98
    new-instance v0, Ljava/util/HashMap;

    invoke-static {}, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisReplyKey;->values()[Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisReplyKey;

    move-result-object v1

    array-length v1, v1

    invoke-direct {v0, v1, v2}, Ljava/util/HashMap;-><init>(IF)V

    iput-object v0, p0, Lio/netty/handler/codec/redis/FixedRedisMessagePool;->stringToSimpleStrings:Ljava/util/Map;

    .line 99
    new-instance v0, Ljava/util/HashMap;

    invoke-static {}, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisReplyKey;->values()[Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisReplyKey;

    move-result-object v1

    array-length v1, v1

    invoke-direct {v0, v1, v2}, Ljava/util/HashMap;-><init>(IF)V

    iput-object v0, p0, Lio/netty/handler/codec/redis/FixedRedisMessagePool;->byteBufToSimpleStrings:Ljava/util/Map;

    .line 100
    invoke-static {}, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisReplyKey;->values()[Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisReplyKey;

    move-result-object v0

    array-length v1, v0

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v1, :cond_0

    aget-object v5, v0, v4

    .line 102
    invoke-virtual {v5}, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisReplyKey;->name()Ljava/lang/String;

    move-result-object v6

    sget-object v7, Lio/netty/util/CharsetUtil;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v6, v7}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v6

    .line 101
    invoke-static {v6}, Lio/netty/buffer/Unpooled;->wrappedBuffer([B)Lio/netty/buffer/ByteBuf;

    move-result-object v6

    invoke-static {v6}, Lio/netty/buffer/Unpooled;->unreleasableBuffer(Lio/netty/buffer/ByteBuf;)Lio/netty/buffer/ByteBuf;

    move-result-object v6

    .line 102
    invoke-virtual {v6}, Lio/netty/buffer/ByteBuf;->asReadOnly()Lio/netty/buffer/ByteBuf;

    move-result-object v6

    .line 103
    new-instance v7, Lio/netty/handler/codec/redis/SimpleStringRedisMessage;

    new-instance v8, Ljava/lang/String;

    .line 104
    invoke-virtual {v5}, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisReplyKey;->name()Ljava/lang/String;

    move-result-object v9

    sget-object v10, Lio/netty/util/CharsetUtil;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v9, v10}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v9

    invoke-static {v9}, Lio/netty/buffer/Unpooled;->wrappedBuffer([B)Lio/netty/buffer/ByteBuf;

    move-result-object v9

    .line 103
    invoke-static {v9}, Lio/netty/buffer/Unpooled;->unreleasableBuffer(Lio/netty/buffer/ByteBuf;)Lio/netty/buffer/ByteBuf;

    move-result-object v9

    .line 104
    invoke-virtual {v9}, Lio/netty/buffer/ByteBuf;->array()[B

    move-result-object v9

    invoke-direct {v8, v9}, Ljava/lang/String;-><init>([B)V

    invoke-direct {v7, v8}, Lio/netty/handler/codec/redis/SimpleStringRedisMessage;-><init>(Ljava/lang/String;)V

    .line 105
    iget-object v8, p0, Lio/netty/handler/codec/redis/FixedRedisMessagePool;->stringToSimpleStrings:Ljava/util/Map;

    invoke-virtual {v5}, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisReplyKey;->name()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v8, v9, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 106
    iget-object v8, p0, Lio/netty/handler/codec/redis/FixedRedisMessagePool;->keyToSimpleStrings:Ljava/util/Map;

    invoke-interface {v8, v5, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 107
    iget-object v5, p0, Lio/netty/handler/codec/redis/FixedRedisMessagePool;->byteBufToSimpleStrings:Ljava/util/Map;

    invoke-interface {v5, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 110
    :cond_0
    new-instance v0, Ljava/util/HashMap;

    invoke-static {}, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;->values()[Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

    move-result-object v1

    array-length v1, v1

    invoke-direct {v0, v1, v2}, Ljava/util/HashMap;-><init>(IF)V

    iput-object v0, p0, Lio/netty/handler/codec/redis/FixedRedisMessagePool;->keyToErrors:Ljava/util/Map;

    .line 111
    new-instance v0, Ljava/util/HashMap;

    invoke-static {}, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;->values()[Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

    move-result-object v1

    array-length v1, v1

    invoke-direct {v0, v1, v2}, Ljava/util/HashMap;-><init>(IF)V

    iput-object v0, p0, Lio/netty/handler/codec/redis/FixedRedisMessagePool;->stringToErrors:Ljava/util/Map;

    .line 112
    new-instance v0, Ljava/util/HashMap;

    invoke-static {}, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;->values()[Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

    move-result-object v1

    array-length v1, v1

    invoke-direct {v0, v1, v2}, Ljava/util/HashMap;-><init>(IF)V

    iput-object v0, p0, Lio/netty/handler/codec/redis/FixedRedisMessagePool;->byteBufToErrors:Ljava/util/Map;

    .line 113
    invoke-static {}, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;->values()[Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

    move-result-object v0

    array-length v1, v0

    :goto_1
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    .line 115
    invoke-virtual {v4}, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;->toString()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lio/netty/util/CharsetUtil;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v5, v6}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v5

    .line 114
    invoke-static {v5}, Lio/netty/buffer/Unpooled;->wrappedBuffer([B)Lio/netty/buffer/ByteBuf;

    move-result-object v5

    invoke-static {v5}, Lio/netty/buffer/Unpooled;->unreleasableBuffer(Lio/netty/buffer/ByteBuf;)Lio/netty/buffer/ByteBuf;

    move-result-object v5

    .line 115
    invoke-virtual {v5}, Lio/netty/buffer/ByteBuf;->asReadOnly()Lio/netty/buffer/ByteBuf;

    move-result-object v5

    .line 116
    new-instance v6, Lio/netty/handler/codec/redis/ErrorRedisMessage;

    new-instance v7, Ljava/lang/String;

    .line 117
    invoke-virtual {v4}, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;->toString()Ljava/lang/String;

    move-result-object v8

    sget-object v9, Lio/netty/util/CharsetUtil;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v8, v9}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v8

    invoke-static {v8}, Lio/netty/buffer/Unpooled;->wrappedBuffer([B)Lio/netty/buffer/ByteBuf;

    move-result-object v8

    .line 116
    invoke-static {v8}, Lio/netty/buffer/Unpooled;->unreleasableBuffer(Lio/netty/buffer/ByteBuf;)Lio/netty/buffer/ByteBuf;

    move-result-object v8

    .line 117
    invoke-virtual {v8}, Lio/netty/buffer/ByteBuf;->array()[B

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/lang/String;-><init>([B)V

    invoke-direct {v6, v7}, Lio/netty/handler/codec/redis/ErrorRedisMessage;-><init>(Ljava/lang/String;)V

    .line 118
    iget-object v7, p0, Lio/netty/handler/codec/redis/FixedRedisMessagePool;->stringToErrors:Ljava/util/Map;

    invoke-virtual {v4}, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v7, v8, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 119
    iget-object v7, p0, Lio/netty/handler/codec/redis/FixedRedisMessagePool;->keyToErrors:Ljava/util/Map;

    invoke-interface {v7, v4, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 120
    iget-object v4, p0, Lio/netty/handler/codec/redis/FixedRedisMessagePool;->byteBufToErrors:Ljava/util/Map;

    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 123
    :cond_1
    new-instance v0, Ljava/util/HashMap;

    const/16 v1, 0x81

    invoke-direct {v0, v1, v2}, Ljava/util/HashMap;-><init>(IF)V

    iput-object v0, p0, Lio/netty/handler/codec/redis/FixedRedisMessagePool;->byteBufToIntegers:Ljava/util/Map;

    .line 124
    new-instance v0, Lio/netty/util/collection/LongObjectHashMap;

    invoke-direct {v0, v1, v2}, Lio/netty/util/collection/LongObjectHashMap;-><init>(IF)V

    iput-object v0, p0, Lio/netty/handler/codec/redis/FixedRedisMessagePool;->longToIntegers:Lio/netty/util/collection/LongObjectMap;

    .line 125
    new-instance v0, Lio/netty/util/collection/LongObjectHashMap;

    invoke-direct {v0, v1, v2}, Lio/netty/util/collection/LongObjectHashMap;-><init>(IF)V

    iput-object v0, p0, Lio/netty/handler/codec/redis/FixedRedisMessagePool;->longToByteBufs:Lio/netty/util/collection/LongObjectMap;

    const-wide/16 v0, -0x1

    :goto_2
    const-wide/16 v2, 0x80

    cmp-long v2, v0, v2

    if-gez v2, :cond_2

    .line 127
    invoke-static {v0, v1}, Lio/netty/handler/codec/redis/RedisCodecUtil;->longToAsciiBytes(J)[B

    move-result-object v2

    .line 128
    invoke-static {v2}, Lio/netty/buffer/Unpooled;->wrappedBuffer([B)Lio/netty/buffer/ByteBuf;

    move-result-object v3

    invoke-static {v3}, Lio/netty/buffer/Unpooled;->unreleasableBuffer(Lio/netty/buffer/ByteBuf;)Lio/netty/buffer/ByteBuf;

    move-result-object v3

    invoke-virtual {v3}, Lio/netty/buffer/ByteBuf;->asReadOnly()Lio/netty/buffer/ByteBuf;

    move-result-object v3

    .line 129
    new-instance v4, Lio/netty/handler/codec/redis/IntegerRedisMessage;

    invoke-direct {v4, v0, v1}, Lio/netty/handler/codec/redis/IntegerRedisMessage;-><init>(J)V

    .line 130
    iget-object v5, p0, Lio/netty/handler/codec/redis/FixedRedisMessagePool;->byteBufToIntegers:Ljava/util/Map;

    invoke-interface {v5, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 131
    iget-object v3, p0, Lio/netty/handler/codec/redis/FixedRedisMessagePool;->longToIntegers:Lio/netty/util/collection/LongObjectMap;

    invoke-interface {v3, v0, v1, v4}, Lio/netty/util/collection/LongObjectMap;->put(JLjava/lang/Object;)Ljava/lang/Object;

    .line 132
    iget-object v3, p0, Lio/netty/handler/codec/redis/FixedRedisMessagePool;->longToByteBufs:Lio/netty/util/collection/LongObjectMap;

    invoke-interface {v3, v0, v1, v2}, Lio/netty/util/collection/LongObjectMap;->put(JLjava/lang/Object;)Ljava/lang/Object;

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    goto :goto_2

    :cond_2
    return-void
.end method


# virtual methods
.method public getByteBufOfInteger(J)[B
    .locals 1

    .line 184
    iget-object v0, p0, Lio/netty/handler/codec/redis/FixedRedisMessagePool;->longToByteBufs:Lio/netty/util/collection/LongObjectMap;

    invoke-interface {v0, p1, p2}, Lio/netty/util/collection/LongObjectMap;->get(J)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    return-object p1
.end method

.method public getError(Lio/netty/buffer/ByteBuf;)Lio/netty/handler/codec/redis/ErrorRedisMessage;
    .locals 1

    .line 169
    iget-object v0, p0, Lio/netty/handler/codec/redis/FixedRedisMessagePool;->byteBufToErrors:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/netty/handler/codec/redis/ErrorRedisMessage;

    return-object p1
.end method

.method public getError(Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;)Lio/netty/handler/codec/redis/ErrorRedisMessage;
    .locals 1

    .line 164
    iget-object v0, p0, Lio/netty/handler/codec/redis/FixedRedisMessagePool;->keyToErrors:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/netty/handler/codec/redis/ErrorRedisMessage;

    return-object p1
.end method

.method public getError(Ljava/lang/String;)Lio/netty/handler/codec/redis/ErrorRedisMessage;
    .locals 1

    .line 156
    iget-object v0, p0, Lio/netty/handler/codec/redis/FixedRedisMessagePool;->stringToErrors:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/netty/handler/codec/redis/ErrorRedisMessage;

    return-object p1
.end method

.method public getInteger(J)Lio/netty/handler/codec/redis/IntegerRedisMessage;
    .locals 1

    .line 174
    iget-object v0, p0, Lio/netty/handler/codec/redis/FixedRedisMessagePool;->longToIntegers:Lio/netty/util/collection/LongObjectMap;

    invoke-interface {v0, p1, p2}, Lio/netty/util/collection/LongObjectMap;->get(J)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/netty/handler/codec/redis/IntegerRedisMessage;

    return-object p1
.end method

.method public getInteger(Lio/netty/buffer/ByteBuf;)Lio/netty/handler/codec/redis/IntegerRedisMessage;
    .locals 1

    .line 179
    iget-object v0, p0, Lio/netty/handler/codec/redis/FixedRedisMessagePool;->byteBufToIntegers:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/netty/handler/codec/redis/IntegerRedisMessage;

    return-object p1
.end method

.method public getSimpleString(Lio/netty/buffer/ByteBuf;)Lio/netty/handler/codec/redis/SimpleStringRedisMessage;
    .locals 1

    .line 151
    iget-object v0, p0, Lio/netty/handler/codec/redis/FixedRedisMessagePool;->byteBufToSimpleStrings:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/netty/handler/codec/redis/SimpleStringRedisMessage;

    return-object p1
.end method

.method public getSimpleString(Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisReplyKey;)Lio/netty/handler/codec/redis/SimpleStringRedisMessage;
    .locals 1

    .line 146
    iget-object v0, p0, Lio/netty/handler/codec/redis/FixedRedisMessagePool;->keyToSimpleStrings:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/netty/handler/codec/redis/SimpleStringRedisMessage;

    return-object p1
.end method

.method public getSimpleString(Ljava/lang/String;)Lio/netty/handler/codec/redis/SimpleStringRedisMessage;
    .locals 1

    .line 138
    iget-object v0, p0, Lio/netty/handler/codec/redis/FixedRedisMessagePool;->stringToSimpleStrings:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/netty/handler/codec/redis/SimpleStringRedisMessage;

    return-object p1
.end method
