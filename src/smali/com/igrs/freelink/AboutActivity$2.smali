.class Lcom/igrs/freelink/AboutActivity$2;
.super Ljava/lang/Object;
.source "AboutActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 72
    iput-object p1, p0, Lcom/igrs/freelink/AboutActivity$2;->this$0:Lcom/igrs/freelink/AboutActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 75
    iget-object p1, p0, Lcom/igrs/freelink/AboutActivity$2;->this$0:Lcom/igrs/freelink/AboutActivity;

    invoke-virtual {p1}, Lcom/igrs/freelink/AboutActivity;->finish()V

    return-void
.end method
