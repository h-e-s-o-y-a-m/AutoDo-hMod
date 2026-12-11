.class Lcom/igrs/freelink/MainActivity$2;
.super Landroidx/viewpager2/widget/ViewPager2$OnPageChangeCallback;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/freelink/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/freelink/MainActivity;


# direct methods
.method constructor <init>(Lcom/igrs/freelink/MainActivity;)V
    .locals 0

    .line 76
    iput-object p1, p0, Lcom/igrs/freelink/MainActivity$2;->this$0:Lcom/igrs/freelink/MainActivity;

    invoke-direct {p0}, Landroidx/viewpager2/widget/ViewPager2$OnPageChangeCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageScrollStateChanged(I)V
    .locals 0

    .line 99
    invoke-super {p0, p1}, Landroidx/viewpager2/widget/ViewPager2$OnPageChangeCallback;->onPageScrollStateChanged(I)V

    return-void
.end method

.method public onPageScrolled(IFI)V
    .locals 0

    .line 79
    invoke-super {p0, p1, p2, p3}, Landroidx/viewpager2/widget/ViewPager2$OnPageChangeCallback;->onPageScrolled(IFI)V

    return-void
.end method

.method public onPageSelected(I)V
    .locals 1

    if-eqz p1, :cond_2

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 92
    :cond_0
    iget-object p1, p0, Lcom/igrs/freelink/MainActivity$2;->this$0:Lcom/igrs/freelink/MainActivity;

    invoke-static {p1}, Lcom/igrs/freelink/MainActivity;->access$200(Lcom/igrs/freelink/MainActivity;)V

    goto :goto_0

    .line 89
    :cond_1
    iget-object p1, p0, Lcom/igrs/freelink/MainActivity$2;->this$0:Lcom/igrs/freelink/MainActivity;

    invoke-static {p1}, Lcom/igrs/freelink/MainActivity;->access$100(Lcom/igrs/freelink/MainActivity;)V

    goto :goto_0

    .line 86
    :cond_2
    iget-object p1, p0, Lcom/igrs/freelink/MainActivity$2;->this$0:Lcom/igrs/freelink/MainActivity;

    invoke-static {p1}, Lcom/igrs/freelink/MainActivity;->access$000(Lcom/igrs/freelink/MainActivity;)V

    :goto_0
    return-void
.end method
