.class public interface abstract Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback;
.super Ljava/lang/Object;
.source "ScreenRecordManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/medialib/ScreenRecordManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "ScreenRecordCallback"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;
    }
.end annotation


# virtual methods
.method public abstract audio_change([B)V
.end method

.method public abstract brightness_change(I)V
.end method

.method public abstract cmd_change(Ljava/lang/String;)V
.end method

.method public abstract rotation_change(ZIII)V
.end method

.method public abstract screen_change(I)V
.end method

.method public abstract screen_state_change(Lcom/igrs/medialib/ScreenRecordManager$ScreenRecordCallback$StateEnum;)V
.end method

.method public abstract video_change([B)V
.end method
