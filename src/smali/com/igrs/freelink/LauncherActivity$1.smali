.class Lcom/igrs/freelink/LauncherActivity$1;
.super Ljava/util/TimerTask;
.source "LauncherActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/freelink/LauncherActivity;->currentDown()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/freelink/LauncherActivity;


# direct methods
.method constructor <init>(Lcom/igrs/freelink/LauncherActivity;)V
    .locals 0

    .line 189
    iput-object p1, p0, Lcom/igrs/freelink/LauncherActivity$1;->this$0:Lcom/igrs/freelink/LauncherActivity;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 194
    iget-object v0, p0, Lcom/igrs/freelink/LauncherActivity$1;->this$0:Lcom/igrs/freelink/LauncherActivity;

    invoke-static {v0}, Lcom/igrs/freelink/LauncherActivity;->access$000(Lcom/igrs/freelink/LauncherActivity;)I

    move-result v0

    # hmod: заставка 1 с вместо 3 с — таймер ничего не ждёт
    const/4 v1, 0x1

    if-lt v0, v1, :cond_0

    .line 195
    iget-object v0, p0, Lcom/igrs/freelink/LauncherActivity$1;->this$0:Lcom/igrs/freelink/LauncherActivity;

    new-instance v1, Lcom/igrs/freelink/LauncherActivity$1$1;

    invoke-direct {v1, p0}, Lcom/igrs/freelink/LauncherActivity$1$1;-><init>(Lcom/igrs/freelink/LauncherActivity$1;)V

    invoke-virtual {v0, v1}, Lcom/igrs/freelink/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    # hmod: переход на главный экран один раз. Таймер гасится только в onStop, а экземпляр заставки,
    # закрытый до показа, onStop не получает — без этого он раз в секунду снова открывал главное окно
    invoke-virtual {p0}, Ljava/util/TimerTask;->cancel()Z

    .line 202
    :cond_0
    iget-object v0, p0, Lcom/igrs/freelink/LauncherActivity$1;->this$0:Lcom/igrs/freelink/LauncherActivity;

    invoke-static {v0}, Lcom/igrs/freelink/LauncherActivity;->access$008(Lcom/igrs/freelink/LauncherActivity;)I

    return-void
.end method
