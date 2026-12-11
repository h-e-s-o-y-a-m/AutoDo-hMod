.class public final enum Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;
.super Ljava/lang/Enum;
.source "ScreenRecordManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "StateEnum"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

.field public static final enum STATE_ENCODE_ERROR:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

.field public static final enum STATE_ENCODE_MP4_SUCCESS:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

.field public static final enum STATE_ENCODE_SUCCESS:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

.field public static final enum STATE_ERROR:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

.field public static final enum STATE_MP4_ERROR:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

.field public static final enum STATE_MP4_REFUSE:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

.field public static final enum STATE_NEED_OVERLAYS:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

.field public static final enum STATE_REFUSE:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

.field public static final enum STATE_SUCCESS:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

.field public static final enum STATE_UNKNOW:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;


# direct methods
.method private static synthetic $values()[Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;
    .locals 3

    const/16 v0, 0xa

    new-array v0, v0, [Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    const/4 v1, 0x0

    .line 506
    sget-object v2, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;->STATE_NEED_OVERLAYS:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;->STATE_ERROR:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;->STATE_MP4_ERROR:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;->STATE_REFUSE:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    sget-object v2, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;->STATE_MP4_REFUSE:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    aput-object v2, v0, v1

    const/4 v1, 0x5

    sget-object v2, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;->STATE_SUCCESS:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    sget-object v2, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;->STATE_ENCODE_SUCCESS:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    aput-object v2, v0, v1

    const/4 v1, 0x7

    sget-object v2, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;->STATE_ENCODE_MP4_SUCCESS:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    aput-object v2, v0, v1

    const/16 v1, 0x8

    sget-object v2, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;->STATE_ENCODE_ERROR:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    aput-object v2, v0, v1

    const/16 v1, 0x9

    sget-object v2, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;->STATE_UNKNOW:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    aput-object v2, v0, v1

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 507
    new-instance v0, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    const-string v1, "STATE_NEED_OVERLAYS"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;->STATE_NEED_OVERLAYS:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    .line 508
    new-instance v0, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    const-string v1, "STATE_ERROR"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;->STATE_ERROR:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    .line 509
    new-instance v0, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    const-string v1, "STATE_MP4_ERROR"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;->STATE_MP4_ERROR:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    .line 510
    new-instance v0, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    const-string v1, "STATE_REFUSE"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;->STATE_REFUSE:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    .line 511
    new-instance v0, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    const-string v1, "STATE_MP4_REFUSE"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;->STATE_MP4_REFUSE:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    .line 512
    new-instance v0, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    const-string v1, "STATE_SUCCESS"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;->STATE_SUCCESS:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    .line 513
    new-instance v0, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    const-string v1, "STATE_ENCODE_SUCCESS"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;->STATE_ENCODE_SUCCESS:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    .line 514
    new-instance v0, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    const-string v1, "STATE_ENCODE_MP4_SUCCESS"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;->STATE_ENCODE_MP4_SUCCESS:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    .line 515
    new-instance v0, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    const-string v1, "STATE_ENCODE_ERROR"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2}, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;->STATE_ENCODE_ERROR:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    .line 516
    new-instance v0, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    const-string v1, "STATE_UNKNOW"

    const/16 v2, 0x9

    invoke-direct {v0, v1, v2}, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;->STATE_UNKNOW:Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    .line 506
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;->$values()[Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    move-result-object v0

    sput-object v0, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;->$VALUES:[Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 506
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;
    .locals 1

    .line 506
    const-class v0, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    return-object p0
.end method

.method public static values()[Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;
    .locals 1

    .line 506
    sget-object v0, Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;->$VALUES:[Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    invoke-virtual {v0}, [Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;

    return-object v0
.end method
