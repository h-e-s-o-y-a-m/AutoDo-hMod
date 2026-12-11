.class Lcom/igrs/freelink/MyApplication$3;
.super Ljava/lang/Object;
.source "MyApplication.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/freelink/MyApplication;->registerActivityLifecycle()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/freelink/MyApplication;


# direct methods
.method constructor <init>(Lcom/igrs/freelink/MyApplication;)V
    .locals 0

    .line 404
    iput-object p1, p0, Lcom/igrs/freelink/MyApplication$3;->this$0:Lcom/igrs/freelink/MyApplication;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 1

    .line 407
    iget-object p2, p0, Lcom/igrs/freelink/MyApplication$3;->this$0:Lcom/igrs/freelink/MyApplication;

    invoke-static {p2}, Lcom/igrs/freelink/MyApplication;->access$300(Lcom/igrs/freelink/MyApplication;)Ljava/util/Stack;

    move-result-object p2

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p2, v0}, Ljava/util/Stack;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .locals 4

    .line 444
    iget-object v0, p0, Lcom/igrs/freelink/MyApplication$3;->this$0:Lcom/igrs/freelink/MyApplication;

    invoke-static {v0}, Lcom/igrs/freelink/MyApplication;->access$300(Lcom/igrs/freelink/MyApplication;)Ljava/util/Stack;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Stack;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 445
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    .line 446
    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    if-nez v1, :cond_1

    .line 449
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    .line 452
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "mFinalCount="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/igrs/freelink/MyApplication$3;->this$0:Lcom/igrs/freelink/MyApplication;

    invoke-static {v3}, Lcom/igrs/freelink/MyApplication;->access$400(Lcom/igrs/freelink/MyApplication;)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "activity="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "onActivityDestroyed"

    invoke-static {v3, v2}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    if-ne v1, p1, :cond_0

    .line 454
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :cond_2
    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .locals 3

    .line 412
    iget-object v0, p0, Lcom/igrs/freelink/MyApplication$3;->this$0:Lcom/igrs/freelink/MyApplication;

    invoke-static {v0}, Lcom/igrs/freelink/MyApplication;->access$408(Lcom/igrs/freelink/MyApplication;)I

    .line 413
    iget-object v0, p0, Lcom/igrs/freelink/MyApplication$3;->this$0:Lcom/igrs/freelink/MyApplication;

    invoke-static {v0}, Lcom/igrs/freelink/MyApplication;->access$400(Lcom/igrs/freelink/MyApplication;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 415
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v2, Lcom/igrs/freelink/event/SwitchApp;

    invoke-direct {v2, v1}, Lcom/igrs/freelink/event/SwitchApp;-><init>(Z)V

    invoke-virtual {v0, v2}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 417
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mFinalCount="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/igrs/freelink/MyApplication$3;->this$0:Lcom/igrs/freelink/MyApplication;

    invoke-static {v1}, Lcom/igrs/freelink/MyApplication;->access$400(Lcom/igrs/freelink/MyApplication;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "activity="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "onActivityStarted"

    invoke-static {v0, p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .locals 3

    .line 430
    iget-object v0, p0, Lcom/igrs/freelink/MyApplication$3;->this$0:Lcom/igrs/freelink/MyApplication;

    invoke-static {v0}, Lcom/igrs/freelink/MyApplication;->access$410(Lcom/igrs/freelink/MyApplication;)I

    .line 431
    iget-object v0, p0, Lcom/igrs/freelink/MyApplication$3;->this$0:Lcom/igrs/freelink/MyApplication;

    invoke-static {v0}, Lcom/igrs/freelink/MyApplication;->access$400(Lcom/igrs/freelink/MyApplication;)I

    move-result v0

    if-nez v0, :cond_0

    .line 433
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v1, Lcom/igrs/freelink/event/SwitchApp;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/igrs/freelink/event/SwitchApp;-><init>(Z)V

    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 435
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mFinalCount="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/igrs/freelink/MyApplication$3;->this$0:Lcom/igrs/freelink/MyApplication;

    invoke-static {v1}, Lcom/igrs/freelink/MyApplication;->access$400(Lcom/igrs/freelink/MyApplication;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "activity="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "onActivityStopped"

    invoke-static {v0, p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
