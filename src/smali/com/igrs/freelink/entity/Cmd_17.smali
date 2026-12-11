.class public Lcom/igrs/freelink/entity/Cmd_17;
.super Ljava/lang/Object;
.source "Cmd_17.java"

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field public cmd:I

.field public fileName:Ljava/lang/String;

.field public language:Ljava/lang/String;

.field public size:I

.field public state:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x11

    .line 16
    iput v0, p0, Lcom/igrs/freelink/entity/Cmd_17;->cmd:I

    const/4 v0, 0x0

    .line 17
    iput v0, p0, Lcom/igrs/freelink/entity/Cmd_17;->state:I

    const-string v1, ""

    .line 18
    iput-object v1, p0, Lcom/igrs/freelink/entity/Cmd_17;->language:Ljava/lang/String;

    .line 19
    iput-object v1, p0, Lcom/igrs/freelink/entity/Cmd_17;->fileName:Ljava/lang/String;

    .line 20
    iput v0, p0, Lcom/igrs/freelink/entity/Cmd_17;->size:I

    return-void
.end method
