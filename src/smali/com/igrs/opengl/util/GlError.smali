.class public final enum Lcom/igrs/opengl/util/GlError;
.super Ljava/lang/Enum;
.source "GlError.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/igrs/opengl/util/GlError;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/igrs/opengl/util/GlError;

.field public static final enum ConfigErr:Lcom/igrs/opengl/util/GlError;

.field public static final enum OK:Lcom/igrs/opengl/util/GlError;


# instance fields
.field code:I

.field msg:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lcom/igrs/opengl/util/GlError;
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [Lcom/igrs/opengl/util/GlError;

    const/4 v1, 0x0

    .line 3
    sget-object v2, Lcom/igrs/opengl/util/GlError;->OK:Lcom/igrs/opengl/util/GlError;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/igrs/opengl/util/GlError;->ConfigErr:Lcom/igrs/opengl/util/GlError;

    aput-object v2, v0, v1

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 5

    .line 5
    new-instance v0, Lcom/igrs/opengl/util/GlError;

    const/4 v1, 0x0

    const-string v2, "ok"

    const-string v3, "OK"

    invoke-direct {v0, v3, v1, v1, v2}, Lcom/igrs/opengl/util/GlError;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/igrs/opengl/util/GlError;->OK:Lcom/igrs/opengl/util/GlError;

    .line 6
    new-instance v0, Lcom/igrs/opengl/util/GlError;

    const/16 v1, 0x65

    const-string v2, "config not support"

    const-string v3, "ConfigErr"

    const/4 v4, 0x1

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/igrs/opengl/util/GlError;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lcom/igrs/opengl/util/GlError;->ConfigErr:Lcom/igrs/opengl/util/GlError;

    .line 3
    invoke-static {}, Lcom/igrs/opengl/util/GlError;->$values()[Lcom/igrs/opengl/util/GlError;

    move-result-object v0

    sput-object v0, Lcom/igrs/opengl/util/GlError;->$VALUES:[Lcom/igrs/opengl/util/GlError;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 9
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 10
    iput p3, p0, Lcom/igrs/opengl/util/GlError;->code:I

    .line 11
    iput-object p4, p0, Lcom/igrs/opengl/util/GlError;->msg:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/igrs/opengl/util/GlError;
    .locals 1

    .line 3
    const-class v0, Lcom/igrs/opengl/util/GlError;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/igrs/opengl/util/GlError;

    return-object p0
.end method

.method public static values()[Lcom/igrs/opengl/util/GlError;
    .locals 1

    .line 3
    sget-object v0, Lcom/igrs/opengl/util/GlError;->$VALUES:[Lcom/igrs/opengl/util/GlError;

    invoke-virtual {v0}, [Lcom/igrs/opengl/util/GlError;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/igrs/opengl/util/GlError;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 1

    .line 20
    iget-object v0, p0, Lcom/igrs/opengl/util/GlError;->msg:Ljava/lang/String;

    return-object v0
.end method

.method public value()I
    .locals 1

    .line 15
    iget v0, p0, Lcom/igrs/opengl/util/GlError;->code:I

    return v0
.end method
