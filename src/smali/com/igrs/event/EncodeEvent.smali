.class public Lcom/igrs/event/EncodeEvent;
.super Ljava/lang/Object;
.source "EncodeEvent.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/igrs/event/EncodeEvent$State;
    }
.end annotation


# instance fields
.field public state:Lcom/igrs/event/EncodeEvent$State;


# direct methods
.method public constructor <init>(Lcom/igrs/event/EncodeEvent$State;)V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    iput-object p1, p0, Lcom/igrs/event/EncodeEvent;->state:Lcom/igrs/event/EncodeEvent$State;

    return-void
.end method
