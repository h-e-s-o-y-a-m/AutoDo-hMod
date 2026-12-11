.class public interface abstract Lcom/igrs/medialib/EncodeThread$EncoderCallback;
.super Ljava/lang/Object;
.source "EncodeThread.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/medialib/EncodeThread;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "EncoderCallback"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;
    }
.end annotation


# virtual methods
.method public abstract encodeStateChange(Lcom/igrs/medialib/EncodeThread$EncoderCallback$StateEnum;)V
.end method

.method public abstract sendVideoMessage([B)V
.end method
