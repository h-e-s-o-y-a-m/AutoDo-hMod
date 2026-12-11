.class public Lcom/igrs/event/P2pEvent;
.super Ljava/lang/Object;
.source "P2pEvent.java"


# static fields
.field public static final TYPE_P2P_CONNECT:I = 0x2761

.field public static final TYPE_P2P_DISCONNECT:I = 0x2762

.field public static final TYPE_P2P_FAIL:I = 0x2763


# instance fields
.field public code:I

.field public p2pDevice:Lcom/igrs/p2p/P2pDevice;


# direct methods
.method public constructor <init>(ILcom/igrs/p2p/P2pDevice;)V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput p1, p0, Lcom/igrs/event/P2pEvent;->code:I

    .line 17
    iput-object p2, p0, Lcom/igrs/event/P2pEvent;->p2pDevice:Lcom/igrs/p2p/P2pDevice;

    return-void
.end method
