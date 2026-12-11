.class public final enum Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;
.super Ljava/lang/Enum;
.source "ScreenRecordManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/medialib/ScreenRecordManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "EncoderEnum"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;

.field public static final enum ENCODER_DEFAULT:Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;

.field public static final enum ENCODER_MP4:Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;


# direct methods
.method private static synthetic $values()[Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;

    const/4 v1, 0x0

    .line 37
    sget-object v2, Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;->ENCODER_DEFAULT:Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;->ENCODER_MP4:Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;

    aput-object v2, v0, v1

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 38
    new-instance v0, Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;

    const-string v1, "ENCODER_DEFAULT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;->ENCODER_DEFAULT:Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;

    .line 39
    new-instance v0, Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;

    const-string v1, "ENCODER_MP4"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;->ENCODER_MP4:Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;

    .line 37
    invoke-static {}, Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;->$values()[Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;

    move-result-object v0

    sput-object v0, Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;->$VALUES:[Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 37
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;
    .locals 1

    .line 37
    const-class v0, Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;

    return-object p0
.end method

.method public static values()[Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;
    .locals 1

    .line 37
    sget-object v0, Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;->$VALUES:[Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;

    invoke-virtual {v0}, [Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/igrs/medialib/ScreenRecordManager$EncoderEnum;

    return-object v0
.end method
