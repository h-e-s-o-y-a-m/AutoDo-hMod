.class Lcom/igrs/common/CrashHandler$1;
.super Ljava/lang/Thread;
.source "CrashHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/common/CrashHandler;->handleException(Ljava/lang/Throwable;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/common/CrashHandler;


# direct methods
.method constructor <init>(Lcom/igrs/common/CrashHandler;)V
    .locals 0

    .line 101
    iput-object p1, p0, Lcom/igrs/common/CrashHandler$1;->this$0:Lcom/igrs/common/CrashHandler;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 105
    invoke-static {}, Landroid/os/Looper;->prepare()V

    .line 106
    invoke-static {}, Lcom/igrs/common/AppConfigure;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "crash"

    invoke-static {v1}, Lcom/igrs/fix/Txt;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 107
    invoke-static {}, Landroid/os/Looper;->loop()V

    return-void
.end method
