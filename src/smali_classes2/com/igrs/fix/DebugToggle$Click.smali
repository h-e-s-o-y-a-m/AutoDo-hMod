.class final Lcom/igrs/fix/DebugToggle$Click;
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
    name = "Click"
.end annotation


# instance fields
.field final a:Landroid/app/Activity;

.field final sw:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/view/View;)V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/igrs/fix/DebugToggle$Click;->a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/igrs/fix/DebugToggle$Click;->sw:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 38
    invoke-static {}, Lcom/igrs/fix/DebugLog;->isEnabled()Z

    move-result p1

    .line 39
    const/4 v0, 0x1

    xor-int/2addr p1, v0

    invoke-static {p1}, Lcom/igrs/fix/DebugLog;->setEnabled(Z)V

    .line 40
    iget-object v1, p0, Lcom/igrs/fix/DebugToggle$Click;->sw:Landroid/view/View;

    invoke-virtual {v1, p1}, Landroid/view/View;->setActivated(Z)V

    .line 41
    if-eqz p1, :cond_1

    .line 42
    iget-object p1, p0, Lcom/igrs/fix/DebugToggle$Click;->a:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget-object v1, p0, Lcom/igrs/fix/DebugToggle$Click;->a:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "hmod_debug_on"

    const-string v3, "string"

    invoke-virtual {p1, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 43
    invoke-static {}, Lcom/igrs/fix/DebugLog;->dirPath()Ljava/lang/String;

    move-result-object v1

    .line 44
    iget-object v2, p0, Lcom/igrs/fix/DebugToggle$Click;->a:Landroid/app/Activity;

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v2, p1, v1}, Landroid/app/Activity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-static {v2, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 46
    :cond_1
    return-void
.end method
