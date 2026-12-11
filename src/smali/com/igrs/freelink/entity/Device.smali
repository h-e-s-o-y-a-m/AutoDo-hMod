.class public Lcom/igrs/freelink/entity/Device;
.super Lorg/litepal/crud/LitePalSupport;
.source "Device.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field public static final STATE_BOND:I = 0x2
    .annotation runtime Lorg/litepal/annotation/Column;
        ignore = true
    .end annotation
.end field

.field public static final STATE_CONNECT:I = 0x1
    .annotation runtime Lorg/litepal/annotation/Column;
        ignore = true
    .end annotation
.end field

.field public static final STATE_LAST:I = -0x1
    .annotation runtime Lorg/litepal/annotation/Column;
        ignore = true
    .end annotation
.end field

.field public static final STATE_NONE:I
    .annotation runtime Lorg/litepal/annotation/Column;
        ignore = true
    .end annotation
.end field


# instance fields
.field public bt_mac:Ljava/lang/String;

.field public bt_name:Ljava/lang/String;

.field public column_index:I
    .annotation runtime Lorg/litepal/annotation/Column;
        ignore = true
    .end annotation
.end field

.field public connectTime:J

.field public connect_index:I
    .annotation runtime Lorg/litepal/annotation/Column;
        ignore = true
    .end annotation
.end field

.field public discoverTime:J
    .annotation runtime Lorg/litepal/annotation/Column;
        ignore = true
    .end annotation
.end field

.field public id:J

.field public ip:Ljava/lang/String;

.field public os:I

.field public p2p_mac:Ljava/lang/String;

.field public port:I

.field public state:I

.field public updateTime:J
    .annotation runtime Lorg/litepal/annotation/Column;
        ignore = true
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 8
    invoke-direct {p0}, Lorg/litepal/crud/LitePalSupport;-><init>()V

    const-string v0, ""

    .line 21
    iput-object v0, p0, Lcom/igrs/freelink/entity/Device;->bt_name:Ljava/lang/String;

    .line 22
    iput-object v0, p0, Lcom/igrs/freelink/entity/Device;->bt_mac:Ljava/lang/String;

    .line 23
    iput-object v0, p0, Lcom/igrs/freelink/entity/Device;->p2p_mac:Ljava/lang/String;

    .line 24
    iput-object v0, p0, Lcom/igrs/freelink/entity/Device;->ip:Ljava/lang/String;

    const v0, 0xddbc

    .line 25
    iput v0, p0, Lcom/igrs/freelink/entity/Device;->port:I

    const/4 v0, 0x0

    .line 28
    iput v0, p0, Lcom/igrs/freelink/entity/Device;->os:I

    .line 29
    iput v0, p0, Lcom/igrs/freelink/entity/Device;->state:I

    const-wide/16 v1, 0x0

    .line 31
    iput-wide v1, p0, Lcom/igrs/freelink/entity/Device;->updateTime:J

    .line 35
    iput v0, p0, Lcom/igrs/freelink/entity/Device;->connect_index:I

    .line 38
    iput v0, p0, Lcom/igrs/freelink/entity/Device;->column_index:I

    .line 41
    iput-wide v1, p0, Lcom/igrs/freelink/entity/Device;->discoverTime:J

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 3

    .line 46
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Device{id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/igrs/freelink/entity/Device;->id:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", bt_name=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/freelink/entity/Device;->bt_name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\', bt_mac=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/freelink/entity/Device;->bt_mac:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\', p2p_mac=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/freelink/entity/Device;->p2p_mac:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\', ip=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/freelink/entity/Device;->ip:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\', port="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/igrs/freelink/entity/Device;->port:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", os="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/igrs/freelink/entity/Device;->os:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", state="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/igrs/freelink/entity/Device;->state:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", connectTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/igrs/freelink/entity/Device;->connectTime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", updateTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/igrs/freelink/entity/Device;->updateTime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", connect_index="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/igrs/freelink/entity/Device;->connect_index:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", column_index="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/igrs/freelink/entity/Device;->column_index:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", discoverTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/igrs/freelink/entity/Device;->discoverTime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
