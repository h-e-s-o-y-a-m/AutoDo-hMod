.class public abstract Lcom/igrs/medialib/BaseDecodecThread;
.super Ljava/lang/Object;
.source "BaseDecodecThread.java"


# instance fields
.field private final TAG:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "DecodecThread"

    .line 4
    iput-object v0, p0, Lcom/igrs/medialib/BaseDecodecThread;->TAG:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract onDestroy()V
.end method

.method public abstract reset()V
.end method

.method public abstract start()V
.end method
