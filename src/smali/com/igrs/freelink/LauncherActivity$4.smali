.class Lcom/igrs/freelink/LauncherActivity$4;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Lcom/igrs/igrsota/VersionHelper$VersionBack;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/freelink/LauncherActivity;->update()V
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

    .line 348
    iput-object p1, p0, Lcom/igrs/freelink/LauncherActivity$4;->this$0:Lcom/igrs/freelink/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public downloadComplete(Landroid/net/Uri;)V
    .locals 2

    .line 360
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "downloadComplete uri= "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "versionCallback"

    invoke-static {v0, p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public versionCallback(ILjava/lang/String;)V
    .locals 2

    .line 351
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " code= "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " msg= "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "versionCallback"

    invoke-static {v0, p2}, Lcom/igrs/common/L;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p2, 0x3

    if-ne p1, p2, :cond_0

    .line 353
    iget-object p1, p0, Lcom/igrs/freelink/LauncherActivity$4;->this$0:Lcom/igrs/freelink/LauncherActivity;

    const/4 p2, 0x4

    invoke-static {p1, p2}, Lcom/igrs/freelink/LauncherActivity;->access$002(Lcom/igrs/freelink/LauncherActivity;I)I

    .line 355
    :cond_0
    iget-object p1, p0, Lcom/igrs/freelink/LauncherActivity$4;->this$0:Lcom/igrs/freelink/LauncherActivity;

    invoke-static {p1}, Lcom/igrs/freelink/LauncherActivity;->access$300(Lcom/igrs/freelink/LauncherActivity;)V

    return-void
.end method
