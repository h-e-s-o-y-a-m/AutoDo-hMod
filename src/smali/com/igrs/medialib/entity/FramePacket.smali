.class public Lcom/igrs/medialib/entity/FramePacket;
.super Ljava/lang/Object;
.source "FramePacket.java"


# instance fields
.field public data:Ljava/nio/ByteBuffer;

.field public isKeyFrame:Z

.field public presentationTimeUs:J

.field public sequenceNumber:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
