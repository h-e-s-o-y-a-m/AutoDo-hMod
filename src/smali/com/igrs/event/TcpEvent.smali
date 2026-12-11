.class public Lcom/igrs/event/TcpEvent;
.super Ljava/lang/Object;
.source "TcpEvent.java"


# static fields
.field public static final TYPE_TCP_ACTIVATED:I = 0x2767

.field public static final TYPE_TCP_CONNECT:I = 0x2761

.field public static final TYPE_TCP_DISCONNECT:I = 0x2762

.field public static final TYPE_TCP_FAIL:I = 0x2763

.field public static final TYPE_TCP_HID:I = 0x2766

.field public static final TYPE_TCP_NO_ACTIVATED:I = 0x2765

.field public static final TYPE_TCP_REFUSE:I = 0x2764

.field public static final TYPE_TCP_RETRY:I = 0x2760


# instance fields
.field public Cmd_0:Lcom/igrs/event/Cmd_0;

.field public code:I

.field public dev_ip:Ljava/lang/String;

.field public dev_mac:Ljava/lang/String;

.field public dev_name:Ljava/lang/String;

.field public state:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput p1, p0, Lcom/igrs/event/TcpEvent;->code:I

    return-void
.end method

.method public constructor <init>(II)V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput p1, p0, Lcom/igrs/event/TcpEvent;->code:I

    .line 27
    iput p2, p0, Lcom/igrs/event/TcpEvent;->state:I

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput p1, p0, Lcom/igrs/event/TcpEvent;->code:I

    .line 40
    iput-object p2, p0, Lcom/igrs/event/TcpEvent;->dev_ip:Ljava/lang/String;

    .line 41
    iput-object p3, p0, Lcom/igrs/event/TcpEvent;->dev_mac:Ljava/lang/String;

    .line 42
    iput-object p4, p0, Lcom/igrs/event/TcpEvent;->dev_name:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/igrs/event/Cmd_0;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput p1, p0, Lcom/igrs/event/TcpEvent;->code:I

    .line 32
    iput-object p2, p0, Lcom/igrs/event/TcpEvent;->dev_ip:Ljava/lang/String;

    .line 33
    iput-object p3, p0, Lcom/igrs/event/TcpEvent;->dev_mac:Ljava/lang/String;

    .line 34
    iput-object p4, p0, Lcom/igrs/event/TcpEvent;->dev_name:Ljava/lang/String;

    .line 35
    iput-object p5, p0, Lcom/igrs/event/TcpEvent;->Cmd_0:Lcom/igrs/event/Cmd_0;

    return-void
.end method
