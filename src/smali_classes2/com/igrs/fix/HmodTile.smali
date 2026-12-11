.class public Lcom/igrs/fix/HmodTile;
.super Landroid/service/quicksettings/TileService;
.source "HmodTile.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Landroid/service/quicksettings/TileService;-><init>()V

    return-void
.end method

.method static requestUpdate(Landroid/content/Context;)V
    .locals 2

    .line 16
    :try_start_0
    new-instance v0, Landroid/content/ComponentName;

    const-class v1, Lcom/igrs/fix/HmodTile;

    invoke-direct {v0, p0, v1}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-static {p0, v0}, Landroid/service/quicksettings/TileService;->requestListeningState(Landroid/content/Context;Landroid/content/ComponentName;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 18
    goto :goto_0

    .line 17
    :catchall_0
    move-exception p0

    .line 19
    :goto_0
    return-void
.end method

.method private update()V
    .locals 4

    .line 30
    invoke-virtual {p0}, Lcom/igrs/fix/HmodTile;->getQsTile()Landroid/service/quicksettings/Tile;

    move-result-object v0

    .line 31
    if-nez v0, :cond_0

    return-void

    .line 32
    :cond_0
    invoke-static {}, Lcom/igrs/fix/ServiceForeground;->isConnected()Z

    move-result v1

    .line 33
    const-string v2, "tile_label"

    invoke-static {v2}, Lcom/igrs/fix/Txt;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/service/quicksettings/Tile;->setLabel(Ljava/lang/CharSequence;)V

    .line 34
    if-eqz v1, :cond_1

    const/4 v2, 0x2

    goto :goto_0

    :cond_1
    const/4 v2, 0x1

    :goto_0
    invoke-virtual {v0, v2}, Landroid/service/quicksettings/Tile;->setState(I)V

    .line 35
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1d

    if-lt v2, v3, :cond_3

    if-eqz v1, :cond_2

    const-string v1, "car_connected"

    goto :goto_1

    :cond_2
    const-string v1, "car_waiting"

    :goto_1
    invoke-static {v1}, Lcom/igrs/fix/Txt;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/service/quicksettings/Tile;->setSubtitle(Ljava/lang/CharSequence;)V

    .line 36
    :cond_3
    invoke-virtual {v0}, Landroid/service/quicksettings/Tile;->updateTile()V

    .line 37
    return-void
.end method


# virtual methods
.method public onClick()V
    .locals 3

    .line 40
    invoke-virtual {p0}, Lcom/igrs/fix/HmodTile;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/igrs/fix/HmodTile;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 41
    if-nez v0, :cond_0

    return-void

    .line 42
    :cond_0
    const/high16 v1, 0x10200000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 44
    :try_start_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x22

    if-lt v1, v2, :cond_1

    .line 45
    const/16 v1, 0x1c8e

    const/high16 v2, 0xc000000

    invoke-static {p0, v1, v0, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/igrs/fix/HmodTile;->startActivityAndCollapse(Landroid/app/PendingIntent;)V

    goto :goto_0

    .line 48
    :cond_1
    invoke-virtual {p0, v0}, Lcom/igrs/fix/HmodTile;->startActivityAndCollapse(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 52
    :goto_0
    goto :goto_1

    .line 50
    :catchall_0
    move-exception v0

    .line 51
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "tile click: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/fix/DebugLog;->event(Ljava/lang/String;)V

    .line 53
    :goto_1
    return-void
.end method

.method public onStartListening()V
    .locals 0

    .line 22
    invoke-direct {p0}, Lcom/igrs/fix/HmodTile;->update()V

    .line 23
    return-void
.end method

.method public onTileAdded()V
    .locals 0

    .line 26
    invoke-direct {p0}, Lcom/igrs/fix/HmodTile;->update()V

    .line 27
    return-void
.end method
