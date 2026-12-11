.class public Lcom/igrs/freelink/event/SystemEvent;
.super Ljava/lang/Object;
.source "SystemEvent.java"


# static fields
.field public static final TYPE_BT_DISABLED:I = 0x2730

.field public static final TYPE_BT_ENABLED:I = 0x2731

.field public static final TYPE_EXIT:I = -0x1

.field public static final TYPE_MOON_STATE:I = 0x2739

.field public static final TYPE_REC_EXIT:I = 0x271e

.field public static final TYPE_REC_FAILED:I = 0x271d

.field public static final TYPE_REC_START:I = 0x271b

.field public static final TYPE_REC_STOP:I = 0x271c

.field public static final TYPE_SHOW_FLAG:I = 0x2773

.field public static final TYPE_SIZE_CHANGE:I = 0x2738

.field public static final TYPE_UPDATE_DEVICE:I = 0x2715

.field public static final TYPE_VIDEO_BITRATE:I = 0x2713

.field public static final TYPE_VIDEO_FPS:I = 0x2712

.field public static final TYPE_VIDEO_REQ_KEY:I = 0x2714

.field public static final TYPE_VIDEO_SIZE:I = 0x2711

.field public static final TYPE_WIFI_DISABLED:I = 0x272e

.field public static final TYPE_WIFI_ENABLED:I = 0x272f

.field public static final TYPE_WIFI_START:I = 0x271f


# instance fields
.field public cmd:I

.field public data:[B

.field public height:I

.field public msg:Ljava/lang/String;

.field public value:I

.field public width:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput p1, p0, Lcom/igrs/freelink/event/SystemEvent;->cmd:I

    return-void
.end method

.method public constructor <init>(II)V
    .locals 0

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    iput p1, p0, Lcom/igrs/freelink/event/SystemEvent;->cmd:I

    .line 53
    iput p2, p0, Lcom/igrs/freelink/event/SystemEvent;->value:I

    return-void
.end method

.method public constructor <init>(I[B)V
    .locals 0

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    iput p1, p0, Lcom/igrs/freelink/event/SystemEvent;->cmd:I

    .line 48
    iput-object p2, p0, Lcom/igrs/freelink/event/SystemEvent;->data:[B

    return-void
.end method
