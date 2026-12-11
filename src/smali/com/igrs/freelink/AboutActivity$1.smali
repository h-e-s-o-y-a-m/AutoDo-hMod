.class Lcom/igrs/freelink/AboutActivity$1;
.super Ljava/lang/Object;
.source "AboutActivity.java"

# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/freelink/AboutActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/freelink/AboutActivity;


# direct methods
.method constructor <init>(Lcom/igrs/freelink/AboutActivity;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/igrs/freelink/AboutActivity$1;->this$0:Lcom/igrs/freelink/AboutActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 2

    if-eqz p2, :cond_0

    .line 55
    invoke-virtual {p2}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result p1

    .line 56
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/igrs/util/ConfigUtil;->setWindowInsetBottom(I)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 58
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "MainActivity onApplyWindowInsets------have:false b:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    return-object p2
.end method
