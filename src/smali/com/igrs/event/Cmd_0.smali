.class public Lcom/igrs/event/Cmd_0;
.super Ljava/lang/Object;
.source "Cmd_0.java"

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field public DeviceModel:Ljava/lang/String;

.field public VIN:Ljava/lang/String;

.field public activeState:I

.field public brightness:I

.field public client_mac:Ljava/lang/String;

.field public cmd:I

.field public dev_mac:Ljava/lang/String;

.field public dev_name:Ljava/lang/String;

.field public faqVersion:I

.field public flavor:Ljava/lang/String;

.field public freeTimes:I

.field public height:I

.field public index:I

.field public model:Ljava/lang/String;

.field public org_lock:I

.field public os:I

.field public packageName:Ljava/lang/String;

.field public password:Ljava/lang/String;

.field public retry:I

.field public safeHeight:F

.field public state:I

.field public versionCode:I

.field public versionName:Ljava/lang/String;

.field public width:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 9
    iput v0, p0, Lcom/igrs/event/Cmd_0;->cmd:I

    const/4 v1, 0x1

    .line 11
    iput v1, p0, Lcom/igrs/event/Cmd_0;->state:I

    .line 19
    iput v0, p0, Lcom/igrs/event/Cmd_0;->os:I

    const/16 v1, 0xa

    .line 30
    iput v1, p0, Lcom/igrs/event/Cmd_0;->freeTimes:I

    const-string v1, ""

    .line 31
    iput-object v1, p0, Lcom/igrs/event/Cmd_0;->flavor:Ljava/lang/String;

    .line 32
    iput-object v1, p0, Lcom/igrs/event/Cmd_0;->model:Ljava/lang/String;

    .line 33
    iput-object v1, p0, Lcom/igrs/event/Cmd_0;->DeviceModel:Ljava/lang/String;

    .line 34
    iput v0, p0, Lcom/igrs/event/Cmd_0;->faqVersion:I

    return-void
.end method
