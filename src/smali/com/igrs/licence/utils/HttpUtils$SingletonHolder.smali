.class Lcom/igrs/licence/utils/HttpUtils$SingletonHolder;
.super Ljava/lang/Object;
.source "HttpUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/licence/utils/HttpUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SingletonHolder"
.end annotation


# static fields
.field static final INSTANCE:Lcom/igrs/licence/utils/HttpUtils;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 47
    new-instance v0, Lcom/igrs/licence/utils/HttpUtils;

    invoke-direct {v0}, Lcom/igrs/licence/utils/HttpUtils;-><init>()V

    sput-object v0, Lcom/igrs/licence/utils/HttpUtils$SingletonHolder;->INSTANCE:Lcom/igrs/licence/utils/HttpUtils;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
