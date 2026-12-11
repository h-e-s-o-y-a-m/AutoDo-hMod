.class public Lcom/igrs/freelink/event/ConnectStateEvent;
.super Ljava/lang/Object;
.source "ConnectStateEvent.java"


# static fields
.field public static final TYPE_CONNECTED:I = 0x68

.field public static final TYPE_CONNECT_A2DP_AP_EN:I = 0x64

.field public static final TYPE_CONNECT_BT:I = 0x65

.field public static final TYPE_CONNECT_CHANGE_UI:I = 0x6a

.field public static final TYPE_CONNECT_TCP:I = 0x67

.field public static final TYPE_DISCONNECTED:I = 0x69

.field public static final TYPE_DISCONNECT_BT:I = 0x66


# instance fields
.field public code:I

.field public device:Lcom/igrs/freelink/entity/Device;

.field public from:Ljava/lang/String;


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput p1, p0, Lcom/igrs/freelink/event/ConnectStateEvent;->code:I

    return-void
.end method

.method public varargs constructor <init>(ILcom/igrs/freelink/entity/Device;[Ljava/lang/String;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput p1, p0, Lcom/igrs/freelink/event/ConnectStateEvent;->code:I

    .line 39
    iput-object p2, p0, Lcom/igrs/freelink/event/ConnectStateEvent;->device:Lcom/igrs/freelink/entity/Device;

    .line 40
    array-length p1, p3

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 41
    aget-object p1, p3, p1

    iput-object p1, p0, Lcom/igrs/freelink/event/ConnectStateEvent;->from:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method public varargs constructor <init>(I[Ljava/lang/String;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput p1, p0, Lcom/igrs/freelink/event/ConnectStateEvent;->code:I

    .line 32
    array-length p1, p2

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 33
    aget-object p1, p2, p1

    iput-object p1, p0, Lcom/igrs/freelink/event/ConnectStateEvent;->from:Ljava/lang/String;

    :cond_0
    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 47
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ConnectStateEvent{code="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/igrs/freelink/event/ConnectStateEvent;->code:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", device="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/freelink/event/ConnectStateEvent;->device:Lcom/igrs/freelink/entity/Device;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", from=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/freelink/event/ConnectStateEvent;->from:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\'}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
