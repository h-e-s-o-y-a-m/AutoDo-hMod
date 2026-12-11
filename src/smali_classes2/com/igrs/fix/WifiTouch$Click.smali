.class final Lcom/igrs/fix/WifiTouch$Click;
.super Ljava/lang/Object;
.source "WifiTouch.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/fix/WifiTouch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Click"
.end annotation


# instance fields
.field final c:Landroid/content/Context;

.field final value:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/widget/TextView;)V
    .locals 0

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/igrs/fix/WifiTouch$Click;->c:Landroid/content/Context;

    iput-object p2, p0, Lcom/igrs/fix/WifiTouch$Click;->value:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/fix/WifiTouch;->access$002(Landroid/content/Context;)Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .line 52
    iget-object p1, p0, Lcom/igrs/fix/WifiTouch$Click;->c:Landroid/content/Context;

    invoke-static {p1}, Lcom/igrs/fix/WifiTouch;->value(Landroid/content/Context;)I

    move-result p1

    invoke-static {}, Lcom/igrs/fix/WifiTouch;->access$100()[I

    move-result-object v0

    const/4 v1, 0x0

    aget v0, v0, v1

    .line 53
    move v2, v1

    :goto_0
    invoke-static {}, Lcom/igrs/fix/WifiTouch;->access$100()[I

    move-result-object v3

    array-length v3, v3

    const/4 v4, 0x1

    if-ge v2, v3, :cond_1

    invoke-static {}, Lcom/igrs/fix/WifiTouch;->access$100()[I

    move-result-object v3

    aget v3, v3, v2

    if-ne v3, p1, :cond_0

    invoke-static {}, Lcom/igrs/fix/WifiTouch;->access$100()[I

    move-result-object p1

    add-int/2addr v2, v4

    invoke-static {}, Lcom/igrs/fix/WifiTouch;->access$100()[I

    move-result-object v0

    array-length v0, v0

    rem-int/2addr v2, v0

    aget v0, p1, v2

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 54
    :cond_1
    :goto_1
    iget-object p1, p0, Lcom/igrs/fix/WifiTouch$Click;->c:Landroid/content/Context;

    const-string v2, "hmod"

    invoke-virtual {p1, v2, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v1, "wifi_touch"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 55
    iget-object p1, p0, Lcom/igrs/fix/WifiTouch$Click;->value:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/igrs/fix/WifiTouch$Click;->c:Landroid/content/Context;

    invoke-static {v1}, Lcom/igrs/fix/WifiTouch;->label(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 56
    if-ltz v0, :cond_2

    iget-object p1, p0, Lcom/igrs/fix/WifiTouch$Click;->c:Landroid/content/Context;

    const-string v0, "wifi_touch_hint"

    invoke-static {v0}, Lcom/igrs/fix/Txt;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 57
    :cond_2
    return-void
.end method
