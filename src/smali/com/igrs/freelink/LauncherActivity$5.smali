.class Lcom/igrs/freelink/LauncherActivity$5;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Lcom/igrs/dialog/AgreementDialog$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/freelink/LauncherActivity;->checkAllDialog()V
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

    .line 379
    iput-object p1, p0, Lcom/igrs/freelink/LauncherActivity$5;->this$0:Lcom/igrs/freelink/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel()V
    .locals 1

    .line 387
    iget-object v0, p0, Lcom/igrs/freelink/LauncherActivity$5;->this$0:Lcom/igrs/freelink/LauncherActivity;

    invoke-virtual {v0}, Lcom/igrs/freelink/LauncherActivity;->finish()V

    return-void
.end method

.method public onSure()V
    .locals 1

    .line 382
    iget-object v0, p0, Lcom/igrs/freelink/LauncherActivity$5;->this$0:Lcom/igrs/freelink/LauncherActivity;

    invoke-static {v0}, Lcom/igrs/freelink/LauncherActivity;->access$400(Lcom/igrs/freelink/LauncherActivity;)V

    return-void
.end method
