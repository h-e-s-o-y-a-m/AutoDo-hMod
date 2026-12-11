.class Lcom/igrs/freelink/util/HttpUtils$SingletonHolder;
.super Ljava/lang/Object;
.source "HttpUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/freelink/util/HttpUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SingletonHolder"
.end annotation


# static fields
.field static final INSTANCE:Lcom/igrs/freelink/util/HttpUtils;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 56
    new-instance v0, Lcom/igrs/freelink/util/HttpUtils;

    invoke-direct {v0}, Lcom/igrs/freelink/util/HttpUtils;-><init>()V

    sput-object v0, Lcom/igrs/freelink/util/HttpUtils$SingletonHolder;->INSTANCE:Lcom/igrs/freelink/util/HttpUtils;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
