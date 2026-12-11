.class final Lcom/igrs/fix/Updater$Deliver;
.super Ljava/lang/Object;
.source "Updater.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/fix/Updater;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Deliver"
.end annotation


# instance fields
.field final f:Lcom/igrs/fix/Updater$Fetch;


# direct methods
.method constructor <init>(Lcom/igrs/fix/Updater$Fetch;)V
    .locals 0

    .line 91
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/igrs/fix/Updater$Deliver;->f:Lcom/igrs/fix/Updater$Fetch;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 92
    iget-object v0, p0, Lcom/igrs/fix/Updater$Deliver;->f:Lcom/igrs/fix/Updater$Fetch;

    iget-object v0, v0, Lcom/igrs/fix/Updater$Fetch;->a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/igrs/fix/Updater$Deliver;->f:Lcom/igrs/fix/Updater$Fetch;

    iget-object v1, v1, Lcom/igrs/fix/Updater$Fetch;->tag:Ljava/lang/String;

    iget-object v2, p0, Lcom/igrs/fix/Updater$Deliver;->f:Lcom/igrs/fix/Updater$Fetch;

    iget-object v2, v2, Lcom/igrs/fix/Updater$Fetch;->url:Ljava/lang/String;

    iget-object v3, p0, Lcom/igrs/fix/Updater$Deliver;->f:Lcom/igrs/fix/Updater$Fetch;

    iget-object v3, v3, Lcom/igrs/fix/Updater$Fetch;->notes:Ljava/lang/String;

    iget-object v4, p0, Lcom/igrs/fix/Updater$Deliver;->f:Lcom/igrs/fix/Updater$Fetch;

    iget-boolean v4, v4, Lcom/igrs/fix/Updater$Fetch;->quiet:Z

    invoke-static {v0, v1, v2, v3, v4}, Lcom/igrs/fix/Updater;->onResult(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method
