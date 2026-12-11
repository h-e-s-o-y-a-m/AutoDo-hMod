.class public Lcom/igrs/event/CmdEvent;
.super Ljava/lang/Object;
.source "CmdEvent.java"


# instance fields
.field public dev_id:Ljava/lang/String;

.field public msg:Ljava/lang/String;

.field public type:I


# direct methods
.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    iput p1, p0, Lcom/igrs/event/CmdEvent;->type:I

    .line 9
    iput-object p2, p0, Lcom/igrs/event/CmdEvent;->dev_id:Ljava/lang/String;

    .line 10
    iput-object p3, p0, Lcom/igrs/event/CmdEvent;->msg:Ljava/lang/String;

    return-void
.end method
