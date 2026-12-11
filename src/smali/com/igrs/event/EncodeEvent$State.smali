.class public final enum Lcom/igrs/event/EncodeEvent$State;
.super Ljava/lang/Enum;
.source "EncodeEvent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/event/EncodeEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "State"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/igrs/event/EncodeEvent$State;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/igrs/event/EncodeEvent$State;

.field public static final enum FAILDED:Lcom/igrs/event/EncodeEvent$State;

.field public static final enum None:Lcom/igrs/event/EncodeEvent$State;

.field public static final enum RETRY:Lcom/igrs/event/EncodeEvent$State;

.field public static final enum SIZECHANGE:Lcom/igrs/event/EncodeEvent$State;


# direct methods
.method private static synthetic $values()[Lcom/igrs/event/EncodeEvent$State;
    .locals 3

    const/4 v0, 0x4

    new-array v0, v0, [Lcom/igrs/event/EncodeEvent$State;

    const/4 v1, 0x0

    .line 9
    sget-object v2, Lcom/igrs/event/EncodeEvent$State;->None:Lcom/igrs/event/EncodeEvent$State;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/igrs/event/EncodeEvent$State;->SIZECHANGE:Lcom/igrs/event/EncodeEvent$State;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/igrs/event/EncodeEvent$State;->RETRY:Lcom/igrs/event/EncodeEvent$State;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/igrs/event/EncodeEvent$State;->FAILDED:Lcom/igrs/event/EncodeEvent$State;

    aput-object v2, v0, v1

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 10
    new-instance v0, Lcom/igrs/event/EncodeEvent$State;

    const-string v1, "None"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/igrs/event/EncodeEvent$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/igrs/event/EncodeEvent$State;->None:Lcom/igrs/event/EncodeEvent$State;

    new-instance v0, Lcom/igrs/event/EncodeEvent$State;

    const-string v1, "SIZECHANGE"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/igrs/event/EncodeEvent$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/igrs/event/EncodeEvent$State;->SIZECHANGE:Lcom/igrs/event/EncodeEvent$State;

    new-instance v0, Lcom/igrs/event/EncodeEvent$State;

    const-string v1, "RETRY"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/igrs/event/EncodeEvent$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/igrs/event/EncodeEvent$State;->RETRY:Lcom/igrs/event/EncodeEvent$State;

    new-instance v0, Lcom/igrs/event/EncodeEvent$State;

    const-string v1, "FAILDED"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/igrs/event/EncodeEvent$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/igrs/event/EncodeEvent$State;->FAILDED:Lcom/igrs/event/EncodeEvent$State;

    .line 9
    invoke-static {}, Lcom/igrs/event/EncodeEvent$State;->$values()[Lcom/igrs/event/EncodeEvent$State;

    move-result-object v0

    sput-object v0, Lcom/igrs/event/EncodeEvent$State;->$VALUES:[Lcom/igrs/event/EncodeEvent$State;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 9
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/igrs/event/EncodeEvent$State;
    .locals 1

    .line 9
    const-class v0, Lcom/igrs/event/EncodeEvent$State;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/igrs/event/EncodeEvent$State;

    return-object p0
.end method

.method public static values()[Lcom/igrs/event/EncodeEvent$State;
    .locals 1

    .line 9
    sget-object v0, Lcom/igrs/event/EncodeEvent$State;->$VALUES:[Lcom/igrs/event/EncodeEvent$State;

    invoke-virtual {v0}, [Lcom/igrs/event/EncodeEvent$State;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/igrs/event/EncodeEvent$State;

    return-object v0
.end method
