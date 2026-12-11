.class public Lcom/igrs/freelink/service/DiscoverService$BondBinder;
.super Landroid/os/Binder;
.source "DiscoverService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/freelink/service/DiscoverService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "BondBinder"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/freelink/service/DiscoverService;


# direct methods
.method public constructor <init>(Lcom/igrs/freelink/service/DiscoverService;)V
    .locals 0

    .line 609
    iput-object p1, p0, Lcom/igrs/freelink/service/DiscoverService$BondBinder;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    return-void
.end method


# virtual methods
.method public getService()Lcom/igrs/freelink/service/DiscoverService;
    .locals 1

    .line 611
    iget-object v0, p0, Lcom/igrs/freelink/service/DiscoverService$BondBinder;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    return-object v0
.end method
