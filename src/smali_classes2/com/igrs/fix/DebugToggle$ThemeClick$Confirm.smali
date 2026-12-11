.class final Lcom/igrs/fix/DebugToggle$ThemeClick$Confirm;
.super Ljava/lang/Object;
.source "DebugToggle.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/fix/DebugToggle$ThemeClick;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Confirm"
.end annotation


# instance fields
.field final a:Landroid/app/Activity;

.field final d:Landroid/app/Dialog;

.field final selected:[I


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/app/Dialog;[I)V
    .locals 0

    .line 119
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/igrs/fix/DebugToggle$ThemeClick$Confirm;->a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/igrs/fix/DebugToggle$ThemeClick$Confirm;->d:Landroid/app/Dialog;

    iput-object p3, p0, Lcom/igrs/fix/DebugToggle$ThemeClick$Confirm;->selected:[I

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 121
    iget-object p1, p0, Lcom/igrs/fix/DebugToggle$ThemeClick$Confirm;->d:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 122
    iget-object p1, p0, Lcom/igrs/fix/DebugToggle$ThemeClick$Confirm;->selected:[I

    if-eqz p1, :cond_1

    const/4 v0, 0x0

    aget p1, p1, v0

    iget-object v1, p0, Lcom/igrs/fix/DebugToggle$ThemeClick$Confirm;->a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/igrs/fix/Ui;->themeMode(Landroid/content/Context;)I

    move-result v1

    if-ne p1, v1, :cond_0

    goto :goto_0

    .line 123
    :cond_0
    iget-object p1, p0, Lcom/igrs/fix/DebugToggle$ThemeClick$Confirm;->a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/igrs/fix/DebugToggle$ThemeClick$Confirm;->selected:[I

    aget v0, v1, v0

    invoke-static {p1, v0}, Lcom/igrs/fix/Ui;->setThemeMode(Landroid/content/Context;I)V

    .line 124
    iget-object p1, p0, Lcom/igrs/fix/DebugToggle$ThemeClick$Confirm;->a:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->recreate()V

    .line 125
    return-void

    .line 122
    :cond_1
    :goto_0
    return-void
.end method
