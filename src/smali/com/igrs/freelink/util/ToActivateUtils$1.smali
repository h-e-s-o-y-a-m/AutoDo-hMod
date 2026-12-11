.class Lcom/igrs/freelink/util/ToActivateUtils$1;
.super Ljava/lang/Object;
.source "ToActivateUtils.java"

# interfaces
.implements Lcom/igrs/licence/LicenceHelper$LicenceBack;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/freelink/util/ToActivateUtils;->onActivate(Lcom/igrs/event/Cmd_0;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cmd_0:Lcom/igrs/event/Cmd_0;

.field final synthetic val$versionName:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/igrs/event/Cmd_0;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 90
    iput-object p1, p0, Lcom/igrs/freelink/util/ToActivateUtils$1;->val$cmd_0:Lcom/igrs/event/Cmd_0;

    iput-object p2, p0, Lcom/igrs/freelink/util/ToActivateUtils$1;->val$versionName:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Ljava/lang/String;)V
    .locals 2

    .line 93
    invoke-static {}, Lcom/igrs/freelink/util/ToActivateUtils;->onDismiss()V

    .line 94
    invoke-static {}, Lcom/igrs/freelink/util/ToActivateUtils;->getCmd0()Lcom/igrs/event/Cmd_0;

    move-result-object p1

    const/4 v0, 0x0

    iput v0, p1, Lcom/igrs/event/Cmd_0;->activeState:I

    .line 95
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance v0, Lcom/igrs/event/TcpEvent;

    const/16 v1, 0x2765

    invoke-direct {v0, v1}, Lcom/igrs/event/TcpEvent;-><init>(I)V

    invoke-virtual {p1, v0}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void
.end method

.method public onSuccess(Ljava/lang/String;)V
    .locals 5

    .line 100
    sget-object v0, Lcom/igrs/licence/LicenceHelper;->INSTANCE:Lcom/igrs/licence/LicenceHelper;

    new-instance v1, Lcom/igrs/licence/entity/LicenceParam;

    iget-object v2, p0, Lcom/igrs/freelink/util/ToActivateUtils$1;->val$cmd_0:Lcom/igrs/event/Cmd_0;

    iget-object v2, v2, Lcom/igrs/event/Cmd_0;->VIN:Ljava/lang/String;

    iget-object v3, p0, Lcom/igrs/freelink/util/ToActivateUtils$1;->val$cmd_0:Lcom/igrs/event/Cmd_0;

    iget-object v3, v3, Lcom/igrs/event/Cmd_0;->packageName:Ljava/lang/String;

    iget-object v4, p0, Lcom/igrs/freelink/util/ToActivateUtils$1;->val$versionName:Ljava/lang/String;

    invoke-direct {v1, v2, v3, v4}, Lcom/igrs/licence/entity/LicenceParam;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1, p1}, Lcom/igrs/licence/LicenceHelper;->checkLicence(Lcom/igrs/licence/entity/LicenceParam;Ljava/lang/String;)Z

    move-result p1

    .line 101
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "data===result=="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 102
    invoke-static {}, Lcom/igrs/freelink/util/ToActivateUtils;->getCmd0()Lcom/igrs/event/Cmd_0;

    move-result-object p1

    const/4 v0, 0x0

    iput v0, p1, Lcom/igrs/event/Cmd_0;->activeState:I

    .line 103
    invoke-static {}, Lcom/igrs/freelink/util/ToActivateUtils;->onDismiss()V

    .line 104
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance v0, Lcom/igrs/event/TcpEvent;

    const/16 v1, 0x2765

    invoke-direct {v0, v1}, Lcom/igrs/event/TcpEvent;-><init>(I)V

    invoke-virtual {p1, v0}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void
.end method
