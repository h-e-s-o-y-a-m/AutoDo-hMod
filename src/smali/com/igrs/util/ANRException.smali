.class public Lcom/igrs/util/ANRException;
.super Ljava/lang/RuntimeException;
.source "ANRException.java"


# direct methods
.method public constructor <init>()V
    .locals 1

    const-string v0, "\u5e94\u7528\u7a0b\u5e8f\u65e0\u54cd\u5e94\uff01\uff01"

    .line 7
    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 8
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v0

    .line 9
    invoke-virtual {v0}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/igrs/util/ANRException;->setStackTrace([Ljava/lang/StackTraceElement;)V

    return-void
.end method
