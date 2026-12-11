.class public final Lio/netty/resolver/dns/DnsServerAddressStreamProviders;
.super Ljava/lang/Object;
.source "DnsServerAddressStreamProviders.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/netty/resolver/dns/DnsServerAddressStreamProviders$DefaultProviderHolder;
    }
.end annotation


# static fields
.field private static final LOGGER:Lio/netty/util/internal/logging/InternalLogger;

.field private static final MACOS_PROVIDER_CLASS_NAME:Ljava/lang/String; = "io.netty.resolver.dns.macos.MacOSDnsServerAddressStreamProvider"

.field private static final STREAM_PROVIDER_CONSTRUCTOR:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "+",
            "Lio/netty/resolver/dns/DnsServerAddressStreamProvider;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 6

    const-string v0, "io.netty.resolver.dns.macos.MacOSDnsServerAddressStreamProvider"

    .line 34
    const-class v1, Lio/netty/resolver/dns/DnsServerAddressStreamProviders;

    .line 35
    invoke-static {v1}, Lio/netty/util/internal/logging/InternalLoggerFactory;->getInstance(Ljava/lang/Class;)Lio/netty/util/internal/logging/InternalLogger;

    move-result-object v1

    sput-object v1, Lio/netty/resolver/dns/DnsServerAddressStreamProviders;->LOGGER:Lio/netty/util/internal/logging/InternalLogger;

    .line 42
    invoke-static {}, Lio/netty/util/internal/PlatformDependent;->isOsx()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    .line 46
    :try_start_0
    new-instance v2, Lio/netty/resolver/dns/DnsServerAddressStreamProviders$1;

    invoke-direct {v2}, Lio/netty/resolver/dns/DnsServerAddressStreamProviders$1;-><init>()V

    invoke-static {v2}, Ljava/security/AccessController;->doPrivileged(Ljava/security/PrivilegedAction;)Ljava/lang/Object;

    move-result-object v2

    .line 59
    instance-of v4, v2, Ljava/lang/Class;

    if-eqz v4, :cond_0

    .line 61
    check-cast v2, Ljava/lang/Class;

    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Class;

    .line 63
    invoke-virtual {v2, v5}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    new-array v4, v4, [Ljava/lang/Object;

    .line 64
    invoke-virtual {v2, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "{}: available"

    .line 65
    invoke-interface {v1, v4, v0}, Lio/netty/util/internal/logging/InternalLogger;->debug(Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v3, v2

    goto :goto_1

    :catch_0
    move-object v3, v2

    goto :goto_0

    .line 67
    :cond_0
    :try_start_2
    check-cast v2, Ljava/lang/Throwable;

    throw v2
    :try_end_2
    .catch Ljava/lang/ClassNotFoundException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception v1

    .line 74
    sget-object v2, Lio/netty/resolver/dns/DnsServerAddressStreamProviders;->LOGGER:Lio/netty/util/internal/logging/InternalLogger;

    const-string v4, "Unable to load {}, fallback to system defaults. This may result in incorrect DNS resolutions on MacOS. Check whether you have a dependency on \'io.netty:netty-resolver-dns-native-macos\'"

    invoke-interface {v2, v4, v0, v1}, Lio/netty/util/internal/logging/InternalLogger;->error(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_1

    .line 70
    :catch_1
    :goto_0
    sget-object v1, Lio/netty/resolver/dns/DnsServerAddressStreamProviders;->LOGGER:Lio/netty/util/internal/logging/InternalLogger;

    const-string v2, "Can not find {} in the classpath, fallback to system defaults. This may result in incorrect DNS resolutions on MacOS. Check whether you have a dependency on \'io.netty:netty-resolver-dns-native-macos\'"

    invoke-interface {v1, v2, v0}, Lio/netty/util/internal/logging/InternalLogger;->warn(Ljava/lang/String;Ljava/lang/Object;)V

    .line 80
    :cond_1
    :goto_1
    sput-object v3, Lio/netty/resolver/dns/DnsServerAddressStreamProviders;->STREAM_PROVIDER_CONSTRUCTOR:Ljava/lang/reflect/Constructor;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static platformDefault()Lio/netty/resolver/dns/DnsServerAddressStreamProvider;
    .locals 2

    .line 94
    sget-object v0, Lio/netty/resolver/dns/DnsServerAddressStreamProviders;->STREAM_PROVIDER_CONSTRUCTOR:Ljava/lang/reflect/Constructor;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    :try_start_0
    new-array v1, v1, [Ljava/lang/Object;

    .line 96
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/netty/resolver/dns/DnsServerAddressStreamProvider;
    :try_end_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 105
    :catch_0
    :cond_0
    invoke-static {}, Lio/netty/resolver/dns/DnsServerAddressStreamProviders;->unixDefault()Lio/netty/resolver/dns/DnsServerAddressStreamProvider;

    move-result-object v0

    return-object v0
.end method

.method public static unixDefault()Lio/netty/resolver/dns/DnsServerAddressStreamProvider;
    .locals 1

    .line 109
    sget-object v0, Lio/netty/resolver/dns/DnsServerAddressStreamProviders$DefaultProviderHolder;->DEFAULT_DNS_SERVER_ADDRESS_STREAM_PROVIDER:Lio/netty/resolver/dns/DnsServerAddressStreamProvider;

    return-object v0
.end method
