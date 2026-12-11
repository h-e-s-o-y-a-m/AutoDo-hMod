.class public final enum Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;
.super Ljava/lang/Enum;
.source "FixedRedisMessagePool.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/netty/handler/codec/redis/FixedRedisMessagePool;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "RedisErrorKey"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

.field public static final enum BUSY:Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

.field public static final enum BUSYKEY:Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

.field public static final enum ERR:Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

.field public static final enum ERR_IDX:Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

.field public static final enum ERR_NOKEY:Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

.field public static final enum ERR_SAMEOBJ:Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

.field public static final enum ERR_SYNTAX:Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

.field public static final enum EXECABORT:Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

.field public static final enum LOADING:Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

.field public static final enum MASTERDOWN:Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

.field public static final enum MISCONF:Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

.field public static final enum NOREPLICAS:Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

.field public static final enum NOSCRIPT:Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

.field public static final enum NOT_AUTH:Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

.field public static final enum OOM:Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

.field public static final enum READONLY:Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

.field public static final enum WRONGTYPE:Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;


# instance fields
.field private final msg:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 20

    .line 39
    new-instance v0, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

    const-string v1, "ERR"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v1}, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;->ERR:Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

    .line 40
    new-instance v1, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

    const-string v3, "ERR index out of range"

    const-string v4, "ERR_IDX"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v3}, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;->ERR_IDX:Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

    .line 41
    new-instance v3, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

    const-string v4, "ERR no such key"

    const-string v6, "ERR_NOKEY"

    const/4 v7, 0x2

    invoke-direct {v3, v6, v7, v4}, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v3, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;->ERR_NOKEY:Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

    .line 42
    new-instance v4, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

    const-string v6, "ERR source and destination objects are the same"

    const-string v8, "ERR_SAMEOBJ"

    const/4 v9, 0x3

    invoke-direct {v4, v8, v9, v6}, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v4, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;->ERR_SAMEOBJ:Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

    .line 43
    new-instance v6, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

    const-string v8, "ERR syntax error"

    const-string v10, "ERR_SYNTAX"

    const/4 v11, 0x4

    invoke-direct {v6, v10, v11, v8}, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v6, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;->ERR_SYNTAX:Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

    .line 44
    new-instance v8, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

    const-string v10, "BUSY Redis is busy running a script. You can only call SCRIPT KILL or SHUTDOWN NOSAVE."

    const-string v12, "BUSY"

    const/4 v13, 0x5

    invoke-direct {v8, v12, v13, v10}, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v8, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;->BUSY:Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

    .line 45
    new-instance v10, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

    const-string v12, "BUSYKEY Target key name already exists."

    const-string v14, "BUSYKEY"

    const/4 v15, 0x6

    invoke-direct {v10, v14, v15, v12}, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v10, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;->BUSYKEY:Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

    .line 46
    new-instance v12, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

    const-string v14, "EXECABORT Transaction discarded because of previous errors."

    const-string v15, "EXECABORT"

    const/4 v13, 0x7

    invoke-direct {v12, v15, v13, v14}, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v12, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;->EXECABORT:Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

    .line 47
    new-instance v14, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

    const-string v15, "LOADING Redis is loading the dataset in memory"

    const-string v13, "LOADING"

    const/16 v11, 0x8

    invoke-direct {v14, v13, v11, v15}, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v14, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;->LOADING:Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

    .line 48
    new-instance v13, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

    const-string v15, "MASTERDOWN Link with MASTER is down and slave-serve-stale-data is set to \'no\'."

    const-string v11, "MASTERDOWN"

    const/16 v9, 0x9

    invoke-direct {v13, v11, v9, v15}, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v13, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;->MASTERDOWN:Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

    .line 49
    new-instance v11, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

    const-string v15, "MISCONF Redis is configured to save RDB snapshots, but is currently not able to persist on disk. Commands that may modify the data set are disabled. Please check Redis logs for details about the error."

    const-string v9, "MISCONF"

    const/16 v7, 0xa

    invoke-direct {v11, v9, v7, v15}, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v11, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;->MISCONF:Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

    .line 52
    new-instance v9, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

    const-string v15, "NOREPLICAS Not enough good slaves to write."

    const-string v7, "NOREPLICAS"

    const/16 v5, 0xb

    invoke-direct {v9, v7, v5, v15}, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v9, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;->NOREPLICAS:Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

    .line 53
    new-instance v7, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

    const-string v15, "NOSCRIPT No matching script. Please use EVAL."

    const-string v5, "NOSCRIPT"

    const/16 v2, 0xc

    invoke-direct {v7, v5, v2, v15}, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v7, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;->NOSCRIPT:Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

    .line 54
    new-instance v5, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

    const-string v15, "OOM command not allowed when used memory > \'maxmemory\'."

    const-string v2, "OOM"

    move-object/from16 v16, v7

    const/16 v7, 0xd

    invoke-direct {v5, v2, v7, v15}, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v5, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;->OOM:Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

    .line 55
    new-instance v2, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

    const-string v15, "READONLY You can\'t write against a read only slave."

    const-string v7, "READONLY"

    move-object/from16 v17, v5

    const/16 v5, 0xe

    invoke-direct {v2, v7, v5, v15}, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v2, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;->READONLY:Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

    .line 56
    new-instance v7, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

    const-string v15, "WRONGTYPE Operation against a key holding the wrong kind of value"

    const-string v5, "WRONGTYPE"

    move-object/from16 v18, v2

    const/16 v2, 0xf

    invoke-direct {v7, v5, v2, v15}, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v7, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;->WRONGTYPE:Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

    .line 57
    new-instance v5, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

    const-string v15, "NOAUTH Authentication required."

    const-string v2, "NOT_AUTH"

    move-object/from16 v19, v7

    const/16 v7, 0x10

    invoke-direct {v5, v2, v7, v15}, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v5, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;->NOT_AUTH:Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

    const/16 v2, 0x11

    new-array v2, v2, [Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

    const/4 v15, 0x0

    aput-object v0, v2, v15

    const/4 v0, 0x1

    aput-object v1, v2, v0

    const/4 v0, 0x2

    aput-object v3, v2, v0

    const/4 v0, 0x3

    aput-object v4, v2, v0

    const/4 v0, 0x4

    aput-object v6, v2, v0

    const/4 v0, 0x5

    aput-object v8, v2, v0

    const/4 v0, 0x6

    aput-object v10, v2, v0

    const/4 v0, 0x7

    aput-object v12, v2, v0

    const/16 v0, 0x8

    aput-object v14, v2, v0

    const/16 v0, 0x9

    aput-object v13, v2, v0

    const/16 v0, 0xa

    aput-object v11, v2, v0

    const/16 v0, 0xb

    aput-object v9, v2, v0

    const/16 v0, 0xc

    aput-object v16, v2, v0

    const/16 v0, 0xd

    aput-object v17, v2, v0

    const/16 v0, 0xe

    aput-object v18, v2, v0

    const/16 v0, 0xf

    aput-object v19, v2, v0

    aput-object v5, v2, v7

    .line 38
    sput-object v2, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;->$VALUES:[Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 61
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 62
    iput-object p3, p0, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;->msg:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;
    .locals 1

    .line 38
    const-class v0, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

    return-object p0
.end method

.method public static values()[Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;
    .locals 1

    .line 38
    sget-object v0, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;->$VALUES:[Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

    invoke-virtual {v0}, [Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 1

    .line 67
    iget-object v0, p0, Lio/netty/handler/codec/redis/FixedRedisMessagePool$RedisErrorKey;->msg:Ljava/lang/String;

    return-object v0
.end method
