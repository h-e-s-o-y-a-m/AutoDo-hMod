.class public final enum Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;
.super Ljava/lang/Enum;
.source "EncodeThread.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/medialib/EncodeThread$EncoderCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "StateEnum"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;

.field public static final enum STATE_ERROR:Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;

.field public static final enum STATE_FALSE:Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;

.field public static final enum STATE_SUCCESS:Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;


# direct methods
.method private static synthetic $values()[Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;
    .locals 3

    const/4 v0, 0x3

    new-array v0, v0, [Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;

    const/4 v1, 0x0

    .line 513
    sget-object v2, Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;->STATE_SUCCESS:Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;->STATE_ERROR:Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;->STATE_FALSE:Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;

    aput-object v2, v0, v1

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 514
    new-instance v0, Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;

    const-string v1, "STATE_SUCCESS"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;->STATE_SUCCESS:Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;

    .line 515
    new-instance v0, Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;

    const-string v1, "STATE_ERROR"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;->STATE_ERROR:Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;

    .line 516
    new-instance v0, Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;

    const-string v1, "STATE_FALSE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;->STATE_FALSE:Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;

    .line 513
    invoke-static {}, Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;->$values()[Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;

    move-result-object v0

    sput-object v0, Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;->$VALUES:[Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 513
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;
    .locals 1

    .line 513
    const-class v0, Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;

    return-object p0
.end method

.method public static values()[Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;
    .locals 1

    .line 513
    sget-object v0, Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;->$VALUES:[Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;

    invoke-virtual {v0}, [Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;

    return-object v0
.end method
