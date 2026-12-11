.class public final enum Lcom/igrs/freelink/carenum/CarModel;
.super Ljava/lang/Enum;
.source "CarModel.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/igrs/freelink/carenum/CarModel;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/igrs/freelink/carenum/CarModel;

.field public static final enum VALUE0:Lcom/igrs/freelink/carenum/CarModel;

.field public static final enum VALUE1:Lcom/igrs/freelink/carenum/CarModel;

.field public static final enum VALUE2:Lcom/igrs/freelink/carenum/CarModel;

.field public static final enum VALUE3:Lcom/igrs/freelink/carenum/CarModel;

.field public static final enum VALUE4:Lcom/igrs/freelink/carenum/CarModel;

.field private static final VALUES:[Lcom/igrs/freelink/carenum/CarModel;


# instance fields
.field private value:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lcom/igrs/freelink/carenum/CarModel;
    .locals 3

    const/4 v0, 0x5

    new-array v0, v0, [Lcom/igrs/freelink/carenum/CarModel;

    const/4 v1, 0x0

    .line 3
    sget-object v2, Lcom/igrs/freelink/carenum/CarModel;->VALUE0:Lcom/igrs/freelink/carenum/CarModel;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/igrs/freelink/carenum/CarModel;->VALUE1:Lcom/igrs/freelink/carenum/CarModel;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/igrs/freelink/carenum/CarModel;->VALUE2:Lcom/igrs/freelink/carenum/CarModel;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/igrs/freelink/carenum/CarModel;->VALUE3:Lcom/igrs/freelink/carenum/CarModel;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    sget-object v2, Lcom/igrs/freelink/carenum/CarModel;->VALUE4:Lcom/igrs/freelink/carenum/CarModel;

    aput-object v2, v0, v1

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 4
    new-instance v0, Lcom/igrs/freelink/carenum/CarModel;

    const/4 v1, 0x0

    const-string v2, "EMPTY"

    const-string v3, "VALUE0"

    invoke-direct {v0, v3, v1, v2}, Lcom/igrs/freelink/carenum/CarModel;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/igrs/freelink/carenum/CarModel;->VALUE0:Lcom/igrs/freelink/carenum/CarModel;

    .line 5
    new-instance v0, Lcom/igrs/freelink/carenum/CarModel;

    const/4 v1, 0x1

    const-string v2, "FX11-J1"

    const-string v3, "VALUE1"

    invoke-direct {v0, v3, v1, v2}, Lcom/igrs/freelink/carenum/CarModel;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/igrs/freelink/carenum/CarModel;->VALUE1:Lcom/igrs/freelink/carenum/CarModel;

    .line 6
    new-instance v0, Lcom/igrs/freelink/carenum/CarModel;

    const/4 v1, 0x2

    const-string v2, "FS11-A2"

    const-string v3, "VALUE2"

    invoke-direct {v0, v3, v1, v2}, Lcom/igrs/freelink/carenum/CarModel;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/igrs/freelink/carenum/CarModel;->VALUE2:Lcom/igrs/freelink/carenum/CarModel;

    .line 8
    new-instance v0, Lcom/igrs/freelink/carenum/CarModel;

    const/4 v1, 0x3

    const-string v2, "G426-J1"

    const-string v3, "VALUE3"

    invoke-direct {v0, v3, v1, v2}, Lcom/igrs/freelink/carenum/CarModel;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/igrs/freelink/carenum/CarModel;->VALUE3:Lcom/igrs/freelink/carenum/CarModel;

    .line 9
    new-instance v0, Lcom/igrs/freelink/carenum/CarModel;

    const/4 v1, 0x4

    const-string v2, "G12"

    const-string v3, "VALUE4"

    invoke-direct {v0, v3, v1, v2}, Lcom/igrs/freelink/carenum/CarModel;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/igrs/freelink/carenum/CarModel;->VALUE4:Lcom/igrs/freelink/carenum/CarModel;

    .line 3
    invoke-static {}, Lcom/igrs/freelink/carenum/CarModel;->$values()[Lcom/igrs/freelink/carenum/CarModel;

    move-result-object v0

    sput-object v0, Lcom/igrs/freelink/carenum/CarModel;->$VALUES:[Lcom/igrs/freelink/carenum/CarModel;

    .line 17
    invoke-static {}, Lcom/igrs/freelink/carenum/CarModel;->values()[Lcom/igrs/freelink/carenum/CarModel;

    move-result-object v0

    sput-object v0, Lcom/igrs/freelink/carenum/CarModel;->VALUES:[Lcom/igrs/freelink/carenum/CarModel;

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

    .line 13
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 14
    iput-object p3, p0, Lcom/igrs/freelink/carenum/CarModel;->value:Ljava/lang/String;

    return-void
.end method

.method public static matcher(Ljava/lang/String;)Lcom/igrs/freelink/carenum/CarModel;
    .locals 5

    .line 20
    sget-object v0, Lcom/igrs/freelink/carenum/CarModel;->VALUES:[Lcom/igrs/freelink/carenum/CarModel;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 21
    iget-object v4, v3, Lcom/igrs/freelink/carenum/CarModel;->value:Ljava/lang/String;

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 25
    :cond_1
    sget-object p0, Lcom/igrs/freelink/carenum/CarModel;->VALUE1:Lcom/igrs/freelink/carenum/CarModel;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/igrs/freelink/carenum/CarModel;
    .locals 1

    .line 3
    const-class v0, Lcom/igrs/freelink/carenum/CarModel;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/igrs/freelink/carenum/CarModel;

    return-object p0
.end method

.method public static values()[Lcom/igrs/freelink/carenum/CarModel;
    .locals 1

    .line 3
    sget-object v0, Lcom/igrs/freelink/carenum/CarModel;->$VALUES:[Lcom/igrs/freelink/carenum/CarModel;

    invoke-virtual {v0}, [Lcom/igrs/freelink/carenum/CarModel;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/igrs/freelink/carenum/CarModel;

    return-object v0
.end method


# virtual methods
.method public getValue()Ljava/lang/String;
    .locals 1

    .line 29
    iget-object v0, p0, Lcom/igrs/freelink/carenum/CarModel;->value:Ljava/lang/String;

    return-object v0
.end method
