.class final Lio/netty/resolver/dns/DnsResolveContext$DnsResolveContextException;
.super Ljava/lang/RuntimeException;
.source "DnsResolveContext.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/netty/resolver/dns/DnsResolveContext;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "DnsResolveContextException"
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field private static final serialVersionUID:J = 0x10c84f0d7b0a7febL


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 118
    const-class v0, Lio/netty/resolver/dns/DnsResolveContext;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 123
    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Z)V
    .locals 2

    const/4 p2, 0x0

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 129
    invoke-direct {p0, p1, v1, p2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;ZZ)V

    return-void
.end method

.method static newStatic(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/String;)Lio/netty/resolver/dns/DnsResolveContext$DnsResolveContextException;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            ")",
            "Lio/netty/resolver/dns/DnsResolveContext$DnsResolveContextException;"
        }
    .end annotation

    .line 142
    invoke-static {}, Lio/netty/util/internal/PlatformDependent;->javaVersion()I

    move-result v0

    const/4 v1, 0x7

    if-lt v0, v1, :cond_0

    .line 143
    new-instance v0, Lio/netty/resolver/dns/DnsResolveContext$DnsResolveContextException;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lio/netty/resolver/dns/DnsResolveContext$DnsResolveContextException;-><init>(Ljava/lang/String;Z)V

    goto :goto_0

    .line 145
    :cond_0
    new-instance v0, Lio/netty/resolver/dns/DnsResolveContext$DnsResolveContextException;

    invoke-direct {v0, p0}, Lio/netty/resolver/dns/DnsResolveContext$DnsResolveContextException;-><init>(Ljava/lang/String;)V

    .line 147
    :goto_0
    invoke-static {v0, p1, p2}, Lio/netty/util/internal/ThrowableUtil;->unknownStackTrace(Ljava/lang/Throwable;Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Throwable;

    move-result-object p0

    check-cast p0, Lio/netty/resolver/dns/DnsResolveContext$DnsResolveContextException;

    return-object p0
.end method


# virtual methods
.method public fillInStackTrace()Ljava/lang/Throwable;
    .locals 0

    return-object p0
.end method
