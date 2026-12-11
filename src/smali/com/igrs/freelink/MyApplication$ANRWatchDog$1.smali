.class Lcom/igrs/freelink/MyApplication$ANRWatchDog$1;
.super Landroid/os/Handler;
.source "MyApplication.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/freelink/MyApplication$ANRWatchDog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 159
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 1

    .line 162
    invoke-static {}, Lcom/igrs/freelink/MyApplication$ANRWatchDog;->access$008()I

    .line 163
    invoke-static {}, Lcom/igrs/freelink/MyApplication$ANRWatchDog;->access$000()I

    move-result p1

    const v0, 0x7fffffff

    rem-int/2addr p1, v0

    invoke-static {p1}, Lcom/igrs/freelink/MyApplication$ANRWatchDog;->access$002(I)I

    return-void
.end method
