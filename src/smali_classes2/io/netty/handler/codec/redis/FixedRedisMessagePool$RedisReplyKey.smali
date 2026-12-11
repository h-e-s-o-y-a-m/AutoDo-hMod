.class public final enum Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisReplyKey;
.super Ljava/lang/Enum;
.source "FixedRedisMessagePool.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/netty/handler/codec/redis/FixedRedisMessagePool;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "RedisReplyKey"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisReplyKey;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisReplyKey;

.field public static final enum OK:Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisReplyKey;

.field public static final enum PONG:Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisReplyKey;

.field public static final enum QUEUED:Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisReplyKey;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 35
    new-instance v0, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisReplyKey;

    const-string v1, "OK"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisReplyKey;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisReplyKey;->OK:Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisReplyKey;

    new-instance v1, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisReplyKey;

    const-string v3, "PONG"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisReplyKey;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisReplyKey;->PONG:Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisReplyKey;

    new-instance v3, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisReplyKey;

    const-string v5, "QUEUED"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisReplyKey;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisReplyKey;->QUEUED:Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisReplyKey;

    const/4 v5, 0x3

    new-array v5, v5, [Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisReplyKey;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    .line 34
    sput-object v5, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisReplyKey;->$VALUES:[Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisReplyKey;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 34
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisReplyKey;
    .locals 1

    .line 34
    const-class v0, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisReplyKey;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisReplyKey;

    return-object p0
.end method

.method public static values()[Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisReplyKey;
    .locals 1

    .line 34
    sget-object v0, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisReplyKey;->$VALUES:[Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisReplyKey;

    invoke-virtual {v0}, [Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisReplyKey;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisReplyKey;

    return-object v0
.end method
