.class Lcom/igrs/common/L$1;
.super Ljava/lang/Object;
.source "L.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/common/L;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 0

    .line 66
    iget p1, p1, Landroid/os/Message;->what:I

    if-nez p1, :cond_0

    .line 67
    invoke-static {}, Lcom/igrs/common/L;->access$000()V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
