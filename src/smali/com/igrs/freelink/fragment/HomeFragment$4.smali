.class Lcom/igrs/freelink/fragment/HomeFragment$4;
.super Ljava/lang/Object;
.source "HomeFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/freelink/fragment/HomeFragment;->showLoading(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/freelink/fragment/HomeFragment;


# direct methods
.method constructor <init>(Lcom/igrs/freelink/fragment/HomeFragment;)V
    .locals 0

    .line 454
    iput-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment$4;->this$0:Lcom/igrs/freelink/fragment/HomeFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 1

    .line 457
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/igrs/freelink/MyApplication;->setCurrent_device(Lcom/igrs/freelink/entity/Device;)V

    return-void
.end method
