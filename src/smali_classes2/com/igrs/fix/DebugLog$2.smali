.class Lcom/igrs/fix/DebugLog$2;
.super Ljava/lang/Object;
.source "DebugLog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/fix/DebugLog;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 100
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 102
    invoke-static {}, Lcom/igrs/fix/DebugLog;->access$000()V

    .line 103
    const/4 v0, 0x1

    invoke-static {v0}, Lcom/igrs/fix/DebugLog;->access$100(Z)V

    .line 104
    const-string v1, "=== \u043e\u0442\u043b\u0430\u0434\u043a\u0430 \u0432\u043a\u043b\u044e\u0447\u0435\u043d\u0430 ==="

    invoke-static {v1}, Lcom/igrs/fix/DebugLog;->access$200(Ljava/lang/String;)V

    .line 105
    const-string v1, "\u0441\u0442\u0430\u0440\u0442"

    invoke-static {v1}, Lcom/igrs/fix/DebugLog;->snapshot(Ljava/lang/String;)V

    .line 106
    invoke-static {v0}, Lcom/igrs/fix/DebugLog;->access$300(Z)V

    .line 107
    return-void
.end method
