.class Lcom/igrs/fix/DebugLog$3;
.super Ljava/lang/Object;
.source "DebugLog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/fix/DebugLog;->stop()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 116
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 118
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/igrs/fix/DebugLog;->access$300(Z)V

    .line 119
    invoke-static {v0}, Lcom/igrs/fix/DebugLog;->access$100(Z)V

    .line 120
    invoke-static {}, Lcom/igrs/fix/DebugLog;->access$400()V

    .line 121
    return-void
.end method
