.class Lcom/igrs/freelink/LauncherActivity$3;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/freelink/LauncherActivity;->toMain()V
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

    .line 229
    iput-object p1, p0, Lcom/igrs/freelink/LauncherActivity$3;->this$0:Lcom/igrs/freelink/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 232
    iget-object p1, p0, Lcom/igrs/freelink/LauncherActivity$3;->this$0:Lcom/igrs/freelink/LauncherActivity;

    invoke-static {p1}, Lcom/igrs/freelink/LauncherActivity;->access$200(Lcom/igrs/freelink/LauncherActivity;)Lcom/igrs/dialog/AlertDialog;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/dialog/AlertDialog;->dismiss()V

    .line 233
    iget-object p1, p0, Lcom/igrs/freelink/LauncherActivity$3;->this$0:Lcom/igrs/freelink/LauncherActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/igrs/freelink/LauncherActivity;->access$202(Lcom/igrs/freelink/LauncherActivity;Lcom/igrs/dialog/AlertDialog;)Lcom/igrs/dialog/AlertDialog;

    .line 234
    iget-object p1, p0, Lcom/igrs/freelink/LauncherActivity$3;->this$0:Lcom/igrs/freelink/LauncherActivity;

    invoke-virtual {p1}, Lcom/igrs/freelink/LauncherActivity;->finish()V

    return-void
.end method
