.class Lio/netty/handler/codec/stomp/StompSubframeEncoder$1$1;
.super Ljava/util/LinkedHashMap;
.source "StompSubframeEncoder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/netty/handler/codec/stomp/StompSubframeEncoder$1;->initialValue()Ljava/util/LinkedHashMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/LinkedHashMap<",
        "Ljava/lang/CharSequence;",
        "Ljava/lang/CharSequence;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lio/netty/handler/codec/stomp/StompSubframeEncoder$1;


# direct methods
.method constructor <init>(Lio/netty/handler/codec/stomp/StompSubframeEncoder$1;IFZ)V
    .locals 0

    .line 62
    iput-object p1, p0, Lio/netty/handler/codec/stomp/StompSubframeEncoder$1$1;->this$0:Lio/netty/handler/codec/stomp/StompSubframeEncoder$1;

    invoke-direct {p0, p2, p3, p4}, Ljava/util/LinkedHashMap;-><init>(IFZ)V

    return-void
.end method


# virtual methods
.method protected removeEldestEntry(Ljava/util/Map$Entry;)Z
    .locals 1

    .line 66
    invoke-virtual {p0}, Lio/netty/handler/codec/stomp/StompSubframeEncoder$1$1;->size()I

    move-result p1

    const/16 v0, 0x20

    if-le p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
