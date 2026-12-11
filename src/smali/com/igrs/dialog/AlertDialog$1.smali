.class Lcom/igrs/dialog/AlertDialog$1;
.super Ljava/lang/Object;
.source "AlertDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/dialog/AlertDialog;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/dialog/AlertDialog;


# direct methods
.method constructor <init>(Lcom/igrs/dialog/AlertDialog;)V
    .locals 0

    .line 33
    iput-object p1, p0, Lcom/igrs/dialog/AlertDialog$1;->this$0:Lcom/igrs/dialog/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 36
    iget-object p1, p0, Lcom/igrs/dialog/AlertDialog$1;->this$0:Lcom/igrs/dialog/AlertDialog;

    invoke-virtual {p1}, Lcom/igrs/dialog/AlertDialog;->dismiss()V

    return-void
.end method
