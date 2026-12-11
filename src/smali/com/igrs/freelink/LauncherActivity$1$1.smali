.class Lcom/igrs/freelink/LauncherActivity$1$1;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/freelink/LauncherActivity$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/igrs/freelink/LauncherActivity$1;


# direct methods
.method constructor <init>(Lcom/igrs/freelink/LauncherActivity$1;)V
    .locals 0

    .line 195
    iput-object p1, p0, Lcom/igrs/freelink/LauncherActivity$1$1;->this$1:Lcom/igrs/freelink/LauncherActivity$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 198
    iget-object v0, p0, Lcom/igrs/freelink/LauncherActivity$1$1;->this$1:Lcom/igrs/freelink/LauncherActivity$1;

    iget-object v0, v0, Lcom/igrs/freelink/LauncherActivity$1;->this$0:Lcom/igrs/freelink/LauncherActivity;

    invoke-static {v0}, Lcom/igrs/freelink/LauncherActivity;->access$100(Lcom/igrs/freelink/LauncherActivity;)V

    return-void
.end method
