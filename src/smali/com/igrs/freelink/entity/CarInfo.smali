.class public Lcom/igrs/freelink/entity/CarInfo;
.super Ljava/lang/Object;
.source "CarInfo.java"

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field public final GEAR_D:I

.field public final GEAR_N:I

.field public final GEAR_P:I

.field public final GEAR_R:I

.field public UNIT_AVG_FUEL:Ljava/lang/String;

.field public UNIT_DRIVEN_DISTANCE:Ljava/lang/String;

.field public UNIT_SPEED:Ljava/lang/String;

.field public UNIT_TIRE_PRESSURE:Ljava/lang/String;

.field public avgOil:F

.field public avgSpeed:F

.field public avg_consume100:F

.field public final cmd:I

.field public current_mileage:F

.field public current_time:F

.field public endurance_mileage:F

.field public fuel_percentage:F

.field private gear:I

.field public gear_show:Ljava/lang/String;

.field public ignition_show:Ljava/lang/String;

.field private ignition_state:F

.field public revTime:Ljava/lang/String;

.field public speed:F

.field public tireStates:[F

.field public vin:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0xf11

    .line 10
    iput v0, p0, Lcom/igrs/freelink/entity/CarInfo;->cmd:I

    const/4 v0, -0x2

    .line 12
    iput v0, p0, Lcom/igrs/freelink/entity/CarInfo;->gear:I

    const/4 v0, 0x4

    new-array v0, v0, [F

    .line 15
    iput-object v0, p0, Lcom/igrs/freelink/entity/CarInfo;->tireStates:[F

    const/4 v0, 0x0

    .line 35
    iput v0, p0, Lcom/igrs/freelink/entity/CarInfo;->GEAR_N:I

    const/4 v0, 0x1

    .line 36
    iput v0, p0, Lcom/igrs/freelink/entity/CarInfo;->GEAR_P:I

    const/4 v0, 0x2

    .line 37
    iput v0, p0, Lcom/igrs/freelink/entity/CarInfo;->GEAR_D:I

    const/4 v0, -0x1

    .line 39
    iput v0, p0, Lcom/igrs/freelink/entity/CarInfo;->GEAR_R:I

    const-string v0, ""

    .line 40
    iput-object v0, p0, Lcom/igrs/freelink/entity/CarInfo;->gear_show:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getGear()I
    .locals 1

    .line 101
    iget v0, p0, Lcom/igrs/freelink/entity/CarInfo;->gear:I

    return v0
.end method

.method public getGear(I)Ljava/lang/String;
    .locals 1

    .line 77
    iput p1, p0, Lcom/igrs/freelink/entity/CarInfo;->gear:I

    const/4 v0, -0x1

    if-eq p1, v0, :cond_3

    if-eqz p1, :cond_2

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    const-string p1, "--"

    goto :goto_0

    :cond_0
    const-string p1, "D"

    goto :goto_0

    :cond_1
    const-string p1, "P"

    goto :goto_0

    :cond_2
    const-string p1, "N"

    goto :goto_0

    :cond_3
    const-string p1, "R"

    .line 97
    :goto_0
    iput-object p1, p0, Lcom/igrs/freelink/entity/CarInfo;->gear_show:Ljava/lang/String;

    return-object p1
.end method

.method public getIgnition_state()F
    .locals 1

    .line 44
    iget v0, p0, Lcom/igrs/freelink/entity/CarInfo;->ignition_state:F

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 173
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CarInfo{cmd=3857, vin=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/igrs/freelink/entity/CarInfo;->vin:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\', gear="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/igrs/freelink/entity/CarInfo;->gear:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", ignition_state="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/igrs/freelink/entity/CarInfo;->ignition_state:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", tireStates="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/freelink/entity/CarInfo;->tireStates:[F

    .line 178
    invoke-static {v1}, Ljava/util/Arrays;->toString([F)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", endurance_mileage="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/igrs/freelink/entity/CarInfo;->endurance_mileage:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", fuel_percentage="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/igrs/freelink/entity/CarInfo;->fuel_percentage:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", avg_consume100="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/igrs/freelink/entity/CarInfo;->avg_consume100:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", current_time="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/igrs/freelink/entity/CarInfo;->current_time:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", avgSpeed="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/igrs/freelink/entity/CarInfo;->avgSpeed:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", speed="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/igrs/freelink/entity/CarInfo;->speed:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", avgOil="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/igrs/freelink/entity/CarInfo;->avgOil:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", current_mileage="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/igrs/freelink/entity/CarInfo;->current_mileage:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", UNIT_AVG_FUEL=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/freelink/entity/CarInfo;->UNIT_AVG_FUEL:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\', UNIT_DRIVEN_DISTANCE=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/freelink/entity/CarInfo;->UNIT_DRIVEN_DISTANCE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\', UNIT_TIRE_PRESSURE=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/freelink/entity/CarInfo;->UNIT_TIRE_PRESSURE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\', UNIT_SPEED=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/freelink/entity/CarInfo;->UNIT_SPEED:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\', GEAR_N=0, GEAR_P=1, GEAR_D=2, GEAR_R=-1, gear_show=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/freelink/entity/CarInfo;->gear_show:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\', ignition_show=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/freelink/entity/CarInfo;->ignition_show:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\'}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
