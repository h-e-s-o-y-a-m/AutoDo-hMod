.class final Lcom/igrs/fix/DebugToggle$Toggle;
.super Ljava/lang/Object;
.source "DebugToggle.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/fix/DebugToggle;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Toggle"
.end annotation


# instance fields
.field final a:Landroid/app/Activity;

.field final sw:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/view/View;)V
    .locals 0

    .line 131
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/igrs/fix/DebugToggle$Toggle;->a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/igrs/fix/DebugToggle$Toggle;->sw:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 134
    invoke-static {}, Lcom/igrs/fix/DebugLog;->isEnabled()Z

    move-result p1

    .line 135
    const/4 v0, 0x1

    xor-int/2addr p1, v0

    invoke-static {p1}, Lcom/igrs/fix/DebugLog;->setEnabled(Z)V

    .line 136
    iget-object v1, p0, Lcom/igrs/fix/DebugToggle$Toggle;->sw:Landroid/view/View;

    invoke-virtual {v1, p1}, Landroid/view/View;->setActivated(Z)V

    .line 137
    invoke-static {}, Lcom/igrs/fix/ServiceForeground;->onDebugChanged()V

    .line 138
    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/igrs/fix/DebugToggle$Toggle;->a:Landroid/app/Activity;

    invoke-static {}, Lcom/igrs/fix/DebugLog;->dirPath()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "hmod_debug_on"

    invoke-static {p1, v2, v1}, Lcom/igrs/fix/DebugToggle;->str(Landroid/app/Activity;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 139
    :cond_0
    return-void
.end method
