.class public Lcom/igrs/freelink/entity/Cmd_4;
.super Ljava/lang/Object;
.source "Cmd_4.java"

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field public bottom:I

.field public brightness:I

.field public cmd:I

.field public distanceX:D

.field public distanceY:D

.field public height:I

.field public network:I

.field public os:I

.field public retry:I

.field public saving:I

.field public width:I


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    .line 16
    iput v0, p0, Lcom/igrs/freelink/entity/Cmd_4;->cmd:I

    const/4 v0, 0x0

    .line 27
    iput v0, p0, Lcom/igrs/freelink/entity/Cmd_4;->os:I

    .line 31
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v0

    const-string v1, "window"

    invoke-virtual {v0, v1}, Lcom/igrs/freelink/MyApplication;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    .line 32
    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 33
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    .line 34
    invoke-virtual {v0, v1}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 35
    iget v0, v1, Landroid/graphics/Point;->x:I

    .line 36
    iget v0, v1, Landroid/graphics/Point;->y:I

    .line 37
    iget v0, v1, Landroid/graphics/Point;->x:I

    iget v2, v1, Landroid/graphics/Point;->y:I

    if-le v0, v2, :cond_0

    .line 38
    iget v0, v1, Landroid/graphics/Point;->y:I

    .line 39
    iget v1, v1, Landroid/graphics/Point;->x:I

    goto :goto_0

    .line 41
    :cond_0
    iget v0, v1, Landroid/graphics/Point;->x:I

    .line 42
    iget v1, v1, Landroid/graphics/Point;->y:I

    .line 46
    :goto_0
    iput v0, p0, Lcom/igrs/freelink/entity/Cmd_4;->width:I

    .line 47
    iput v1, p0, Lcom/igrs/freelink/entity/Cmd_4;->height:I

    .line 48
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/util/ConfigUtil;->getWindowInsetBottom()I

    move-result v0

    iput v0, p0, Lcom/igrs/freelink/entity/Cmd_4;->bottom:I

    .line 50
    :try_start_0
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/freelink/MyApplication;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "screen_brightness"

    invoke-static {v0, v1}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/igrs/freelink/entity/Cmd_4;->brightness:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 52
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 54
    :goto_1
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/igrs/util/ConfigUtil;->get_brightness()Z

    move-result v0

    iput v0, p0, Lcom/igrs/freelink/entity/Cmd_4;->saving:I

    return-void
.end method
