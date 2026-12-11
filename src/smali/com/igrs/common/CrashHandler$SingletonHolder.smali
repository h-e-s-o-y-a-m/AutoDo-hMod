.class Lcom/igrs/common/CrashHandler$SingletonHolder;
.super Ljava/lang/Object;
.source "CrashHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/common/CrashHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SingletonHolder"
.end annotation


# static fields
.field private static final INSTANCE:Lcom/igrs/common/CrashHandler;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 49
    new-instance v0, Lcom/igrs/common/CrashHandler;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/igrs/common/CrashHandler;-><init>(Lcom/igrs/common/CrashHandler$1;)V

    sput-object v0, Lcom/igrs/common/CrashHandler$SingletonHolder;->INSTANCE:Lcom/igrs/common/CrashHandler;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$100()Lcom/igrs/common/CrashHandler;
    .locals 1

    .line 48
    sget-object v0, Lcom/igrs/common/CrashHandler$SingletonHolder;->INSTANCE:Lcom/igrs/common/CrashHandler;

    return-object v0
.end method
