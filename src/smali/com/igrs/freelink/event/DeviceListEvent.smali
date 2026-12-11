.class public Lcom/igrs/freelink/event/DeviceListEvent;
.super Ljava/lang/Object;
.source "DeviceListEvent.java"


# static fields
.field public static final TYPE_DISCOVER_ADD:I = 0x2711

.field public static final TYPE_DISCOVER_SCAN:I = 0x2710

.field public static final TYPE_HOLE:I = 0x2774


# instance fields
.field public code:I

.field public device:Lcom/igrs/freelink/entity/Device;

.field public from:Ljava/lang/String;


# direct methods
.method public varargs constructor <init>(ILcom/igrs/freelink/entity/Device;[Ljava/lang/String;)V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput p1, p0, Lcom/igrs/freelink/event/DeviceListEvent;->code:I

    .line 24
    iput-object p2, p0, Lcom/igrs/freelink/event/DeviceListEvent;->device:Lcom/igrs/freelink/entity/Device;

    .line 25
    array-length p1, p3

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 26
    aget-object p1, p3, p1

    iput-object p1, p0, Lcom/igrs/freelink/event/DeviceListEvent;->from:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method public varargs constructor <init>(I[Ljava/lang/String;)V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iput p1, p0, Lcom/igrs/freelink/event/DeviceListEvent;->code:I

    .line 18
    array-length p1, p2

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 19
    aget-object p1, p2, p1

    iput-object p1, p0, Lcom/igrs/freelink/event/DeviceListEvent;->from:Ljava/lang/String;

    :cond_0
    return-void
.end method
