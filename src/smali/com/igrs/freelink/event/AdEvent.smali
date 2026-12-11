.class public Lcom/igrs/freelink/event/AdEvent;
.super Ljava/lang/Object;
.source "AdEvent.java"


# static fields
.field public static final cmd_0:B = 0x0t

.field public static final cmd_3:B = 0x3t

.field public static final cmd_4_bond:B = 0x4t

.field public static final cmd_5_connect:B = 0x5t

.field public static final cmd_6_hid:B = 0x6t


# instance fields
.field public index:I

.field public operate:I

.field public pc_mac:Ljava/lang/String;

.field public phone_mac:Ljava/lang/String;


# direct methods
.method public constructor <init>(IILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iput p1, p0, Lcom/igrs/freelink/event/AdEvent;->operate:I

    .line 18
    iput p2, p0, Lcom/igrs/freelink/event/AdEvent;->index:I

    .line 19
    iput-object p3, p0, Lcom/igrs/freelink/event/AdEvent;->phone_mac:Ljava/lang/String;

    .line 20
    iput-object p4, p0, Lcom/igrs/freelink/event/AdEvent;->pc_mac:Ljava/lang/String;

    return-void
.end method
