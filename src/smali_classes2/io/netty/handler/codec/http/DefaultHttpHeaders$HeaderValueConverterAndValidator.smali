.class final Lio/netty/handler/codec/http/DefaultHttpHeaders$HeaderValueConverterAndValidator;
.super Lio/netty/handler/codec/http/DefaultHttpHeaders$HeaderValueConverter;
.source "DefaultHttpHeaders.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/netty/handler/codec/http/DefaultHttpHeaders;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "HeaderValueConverterAndValidator"
.end annotation


# static fields
.field static final INSTANCE:Lio/netty/handler/codec/http/DefaultHttpHeaders$HeaderValueConverterAndValidator;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 453
    new-instance v0, Lio/netty/handler/codec/http/DefaultHttpHeaders$HeaderValueConverterAndValidator;

    invoke-direct {v0}, Lio/netty/handler/codec/http/DefaultHttpHeaders$HeaderValueConverterAndValidator;-><init>()V

    sput-object v0, Lio/netty/handler/codec/http/DefaultHttpHeaders$HeaderValueConverterAndValidator;->INSTANCE:Lio/netty/handler/codec/http/DefaultHttpHeaders$HeaderValueConverterAndValidator;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 452
    invoke-direct {p0, v0}, Lio/netty/handler/codec/http/DefaultHttpHeaders$HeaderValueConverter;-><init>(Lio/netty/handler/codec/http/DefaultHttpHeaders$1;)V

    return-void
.end method

.method private static validateValueChar(Ljava/lang/CharSequence;IC)I
    .locals 2

    and-int/lit8 p0, p2, -0x10

    if-nez p0, :cond_3

    if-eqz p2, :cond_2

    const/16 p0, 0xb

    if-eq p2, p0, :cond_1

    const/16 p0, 0xc

    if-eq p2, p0, :cond_0

    goto :goto_0

    .line 485
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "a header value contains a prohibited character \'\\f\'"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 483
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "a header value contains a prohibited character \'\\v\'"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 481
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "a header value contains a prohibited character \'\u0000\'"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    :goto_0
    const/16 p0, 0xa

    const/4 v0, 0x1

    const/4 v1, 0x2

    if-eqz p1, :cond_9

    if-eq p1, v0, :cond_7

    if-eq p1, v1, :cond_4

    goto :goto_2

    :cond_4
    const/16 p0, 0x9

    if-eq p2, p0, :cond_6

    const/16 p0, 0x20

    if-ne p2, p0, :cond_5

    goto :goto_1

    .line 514
    :cond_5
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "only \' \' and \'\\t\' are allowed after \'\\n\'"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_6
    :goto_1
    const/4 p0, 0x0

    return p0

    :cond_7
    if-ne p2, p0, :cond_8

    return v1

    .line 507
    :cond_8
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "only \'\\n\' is allowed after \'\\r\'"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_9
    if-eq p2, p0, :cond_b

    const/16 p0, 0xd

    if-eq p2, p0, :cond_a

    :goto_2
    return p1

    :cond_a
    return v0

    :cond_b
    return v1
.end method


# virtual methods
.method public convertObject(Ljava/lang/Object;)Ljava/lang/CharSequence;
    .locals 3

    .line 457
    invoke-super {p0, p1}, Lio/netty/handler/codec/http/DefaultHttpHeaders$HeaderValueConverter;->convertObject(Ljava/lang/Object;)Ljava/lang/CharSequence;

    move-result-object p1

    const/4 v0, 0x0

    move v1, v0

    .line 460
    :goto_0
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-ge v0, v2, :cond_0

    .line 461
    invoke-interface {p1, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    invoke-static {p1, v1, v2}, Lio/netty/handler/codec/http/DefaultHttpHeaders$HeaderValueConverterAndValidator;->validateValueChar(Ljava/lang/CharSequence;IC)I

    move-result v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    if-nez v1, :cond_1

    return-object p1

    .line 465
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "a header value must not end with \'\\r\' or \'\\n\'"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public bridge synthetic convertObject(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 452
    invoke-virtual {p0, p1}, Lio/netty/handler/codec/http/DefaultHttpHeaders$HeaderValueConverterAndValidator;->convertObject(Ljava/lang/Object;)Ljava/lang/CharSequence;

    move-result-object p1

    return-object p1
.end method
