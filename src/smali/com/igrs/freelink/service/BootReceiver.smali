.class public Lcom/igrs/freelink/service/BootReceiver;
.super Landroid/content/BroadcastReceiver;
.source "BootReceiver.java"


# instance fields
.field private action:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 11
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    const/4 v0, 0x0

    .line 12
    iput-object v0, p0, Lcom/igrs/freelink/service/BootReceiver;->action:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    .line 16
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/igrs/freelink/service/BootReceiver;->action:Ljava/lang/String;

    const-string v0, "android.intent.action.BOOT_COMPLETED"

    .line 17
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const-string p2, "BootReceiver->start BaseService"

    .line 18
    invoke-static {p2}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 19
    new-instance p2, Landroid/content/Intent;

    const-class v0, Lcom/igrs/freelink/service/BaseService;

    invoke-direct {p2, p1, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, p2}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    :cond_0
    return-void
.end method
