.class Lcom/igrs/freelink/DevicesListActivity$2;
.super Ljava/lang/Object;
.source "DevicesListActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/freelink/DevicesListActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/freelink/DevicesListActivity;


# direct methods
.method constructor <init>(Lcom/igrs/freelink/DevicesListActivity;)V
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/igrs/freelink/DevicesListActivity$2;->this$0:Lcom/igrs/freelink/DevicesListActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 83
    iget-object p1, p0, Lcom/igrs/freelink/DevicesListActivity$2;->this$0:Lcom/igrs/freelink/DevicesListActivity;

    invoke-virtual {p1}, Lcom/igrs/freelink/DevicesListActivity;->finish()V

    return-void
.end method
