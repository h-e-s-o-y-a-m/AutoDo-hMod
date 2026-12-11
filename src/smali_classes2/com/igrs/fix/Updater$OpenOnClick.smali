.class final Lcom/igrs/fix/Updater$OpenOnClick;
.super Ljava/lang/Object;
.source "Updater.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/fix/Updater;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "OpenOnClick"
.end annotation


# instance fields
.field final a:Landroid/app/Activity;

.field final url:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0

    .line 97
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/igrs/fix/Updater$OpenOnClick;->a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/igrs/fix/Updater$OpenOnClick;->url:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 98
    iget-object p1, p0, Lcom/igrs/fix/Updater$OpenOnClick;->a:Landroid/app/Activity;

    iget-object p2, p0, Lcom/igrs/fix/Updater$OpenOnClick;->url:Ljava/lang/String;

    invoke-static {p1, p2}, Lcom/igrs/fix/Updater;->open(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method
