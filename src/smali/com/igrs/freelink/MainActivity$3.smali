.class Lcom/igrs/freelink/MainActivity$3;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/igrs/dialog/HelpDialog$OnISeeClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/freelink/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/freelink/MainActivity;


# direct methods
.method constructor <init>(Lcom/igrs/freelink/MainActivity;)V
    .locals 0

    .line 109
    iput-object p1, p0, Lcom/igrs/freelink/MainActivity$3;->this$0:Lcom/igrs/freelink/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onISeeClick()V
    .locals 2

    .line 112
    invoke-static {}, Lcom/igrs/util/ConfigUtil;->getInstance()Lcom/igrs/util/ConfigUtil;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/igrs/util/ConfigUtil;->setIsHelpShow(Z)V

    .line 113
    iget-object v0, p0, Lcom/igrs/freelink/MainActivity$3;->this$0:Lcom/igrs/freelink/MainActivity;

    invoke-static {v0}, Lcom/igrs/freelink/MainActivity;->access$300(Lcom/igrs/freelink/MainActivity;)V

    return-void
.end method
