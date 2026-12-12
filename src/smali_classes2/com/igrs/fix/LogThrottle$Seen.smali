.class final Lcom/igrs/fix/LogThrottle$Seen;
.super Ljava/lang/Object;
.source "LogThrottle.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/fix/LogThrottle;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Seen"
.end annotation


# instance fields
.field at:J

.field msg:Ljava/lang/String;

.field skipped:I


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/igrs/fix/LogThrottle$1;)V
    .locals 0

    .line 23
    invoke-direct {p0}, Lcom/igrs/fix/LogThrottle$Seen;-><init>()V

    return-void
.end method
