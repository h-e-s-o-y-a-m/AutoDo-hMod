.class Lcom/igrs/statusBar/StatusBarCompatLollipop$2;
.super Ljava/lang/Object;
.source "StatusBarCompatLollipop.java"

# interfaces
.implements Lcom/google/android/material/appbar/AppBarLayout$OnOffsetChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/statusBar/StatusBarCompatLollipop;->setStatusBarColorForCollapsingToolbar(Landroidx/appcompat/app/AppCompatActivity;Lcom/google/android/material/appbar/AppBarLayout;Lcom/google/android/material/appbar/CollapsingToolbarLayout;Landroidx/appcompat/widget/Toolbar;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$collapsingToolbarLayout:Lcom/google/android/material/appbar/CollapsingToolbarLayout;

.field final synthetic val$statusColor:I

.field final synthetic val$windowWeakReference:Ljava/lang/ref/WeakReference;


# direct methods
.method constructor <init>(Ljava/lang/ref/WeakReference;Lcom/google/android/material/appbar/CollapsingToolbarLayout;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 156
    iput-object p1, p0, Lcom/igrs/statusBar/StatusBarCompatLollipop$2;->val$windowWeakReference:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Lcom/igrs/statusBar/StatusBarCompatLollipop$2;->val$collapsingToolbarLayout:Lcom/google/android/material/appbar/CollapsingToolbarLayout;

    iput p3, p0, Lcom/igrs/statusBar/StatusBarCompatLollipop$2;->val$statusColor:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onOffsetChanged(Lcom/google/android/material/appbar/AppBarLayout;I)V
    .locals 3

    .line 159
    iget-object v0, p0, Lcom/igrs/statusBar/StatusBarCompatLollipop$2;->val$windowWeakReference:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/Window;

    if-eqz v0, :cond_1

    .line 161
    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p2

    invoke-virtual {p1}, Lcom/google/android/material/appbar/AppBarLayout;->getHeight()I

    move-result p1

    iget-object v1, p0, Lcom/igrs/statusBar/StatusBarCompatLollipop$2;->val$collapsingToolbarLayout:Lcom/google/android/material/appbar/CollapsingToolbarLayout;

    invoke-virtual {v1}, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getScrimVisibleHeightTrigger()I

    move-result v1

    sub-int/2addr p1, v1

    if-le p2, p1, :cond_0

    .line 162
    invoke-virtual {v0}, Landroid/view/Window;->getStatusBarColor()I

    move-result p1

    iget p2, p0, Lcom/igrs/statusBar/StatusBarCompatLollipop$2;->val$statusColor:I

    if-eq p1, p2, :cond_1

    .line 163
    invoke-virtual {v0}, Landroid/view/Window;->getStatusBarColor()I

    move-result p1

    iget p2, p0, Lcom/igrs/statusBar/StatusBarCompatLollipop$2;->val$statusColor:I

    iget-object v0, p0, Lcom/igrs/statusBar/StatusBarCompatLollipop$2;->val$collapsingToolbarLayout:Lcom/google/android/material/appbar/CollapsingToolbarLayout;

    invoke-virtual {v0}, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getScrimAnimationDuration()J

    move-result-wide v0

    iget-object v2, p0, Lcom/igrs/statusBar/StatusBarCompatLollipop$2;->val$windowWeakReference:Ljava/lang/ref/WeakReference;

    invoke-static {p1, p2, v0, v1, v2}, Lcom/igrs/statusBar/StatusBarCompatLollipop;->access$000(IIJLjava/lang/ref/WeakReference;)V

    goto :goto_0

    .line 166
    :cond_0
    invoke-virtual {v0}, Landroid/view/Window;->getStatusBarColor()I

    move-result p1

    if-eqz p1, :cond_1

    .line 167
    invoke-virtual {v0}, Landroid/view/Window;->getStatusBarColor()I

    move-result p1

    iget-object p2, p0, Lcom/igrs/statusBar/StatusBarCompatLollipop$2;->val$collapsingToolbarLayout:Lcom/google/android/material/appbar/CollapsingToolbarLayout;

    invoke-virtual {p2}, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getScrimAnimationDuration()J

    move-result-wide v0

    iget-object p2, p0, Lcom/igrs/statusBar/StatusBarCompatLollipop$2;->val$windowWeakReference:Ljava/lang/ref/WeakReference;

    const/4 v2, 0x0

    invoke-static {p1, v2, v0, v1, p2}, Lcom/igrs/statusBar/StatusBarCompatLollipop;->access$000(IIJLjava/lang/ref/WeakReference;)V

    :cond_1
    :goto_0
    return-void
.end method
