.class Lcom/igrs/freelink/fragment/HomeFragment$13;
.super Landroid/database/ContentObserver;
.source "HomeFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/freelink/fragment/HomeFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/freelink/fragment/HomeFragment;


# direct methods
.method constructor <init>(Lcom/igrs/freelink/fragment/HomeFragment;Landroid/os/Handler;)V
    .locals 0

    .line 823
    iput-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment$13;->this$0:Lcom/igrs/freelink/fragment/HomeFragment;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .locals 2

    .line 826
    invoke-super {p0, p1}, Landroid/database/ContentObserver;->onChange(Z)V

    .line 827
    iget-object p1, p0, Lcom/igrs/freelink/fragment/HomeFragment$13;->this$0:Lcom/igrs/freelink/fragment/HomeFragment;

    invoke-static {p1}, Lcom/igrs/freelink/fragment/HomeFragment;->access$900(Lcom/igrs/freelink/fragment/HomeFragment;)Landroid/location/LocationManager;

    move-result-object p1

    const-string v0, "gps"

    invoke-virtual {p1, v0}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result p1

    .line 828
    iget-object v0, p0, Lcom/igrs/freelink/fragment/HomeFragment$13;->this$0:Lcom/igrs/freelink/fragment/HomeFragment;

    invoke-static {v0}, Lcom/igrs/freelink/fragment/HomeFragment;->access$800(Lcom/igrs/freelink/fragment/HomeFragment;)Lcom/igrs/freelink/databinding/FragmentHomeBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/igrs/freelink/databinding/FragmentHomeBinding;->btnState:Landroidx/appcompat/widget/AppCompatTextView;

    new-instance v1, Lcom/igrs/freelink/fragment/HomeFragment$13$1;

    invoke-direct {v1, p0, p1}, Lcom/igrs/freelink/fragment/HomeFragment$13$1;-><init>(Lcom/igrs/freelink/fragment/HomeFragment$13;Z)V

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/AppCompatTextView;->post(Ljava/lang/Runnable;)Z

    .line 837
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "gps enabled? "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    return-void
.end method
