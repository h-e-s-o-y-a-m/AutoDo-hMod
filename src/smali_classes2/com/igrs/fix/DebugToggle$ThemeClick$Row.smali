.class final Lcom/igrs/fix/DebugToggle$ThemeClick$Row;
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
    name = "Row"
.end annotation


# instance fields
.field final idx:I

.field final root:Landroid/view/View;

.field final selected:[I


# direct methods
.method constructor <init>(Landroid/view/View;[II)V
    .locals 0

    .line 103
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/igrs/fix/DebugToggle$ThemeClick$Row;->root:Landroid/view/View;

    iput-object p2, p0, Lcom/igrs/fix/DebugToggle$ThemeClick$Row;->selected:[I

    iput p3, p0, Lcom/igrs/fix/DebugToggle$ThemeClick$Row;->idx:I

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 104
    iget-object p1, p0, Lcom/igrs/fix/DebugToggle$ThemeClick$Row;->selected:[I

    iget v0, p0, Lcom/igrs/fix/DebugToggle$ThemeClick$Row;->idx:I

    const/4 v1, 0x0

    aput v0, p1, v1

    iget-object p1, p0, Lcom/igrs/fix/DebugToggle$ThemeClick$Row;->root:Landroid/view/View;

    invoke-static {p1, v0}, Lcom/igrs/fix/DebugToggle$ThemeClick;->mark(Landroid/view/View;I)V

    return-void
.end method
