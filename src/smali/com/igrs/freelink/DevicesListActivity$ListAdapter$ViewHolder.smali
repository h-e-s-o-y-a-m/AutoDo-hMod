.class Lcom/igrs/freelink/DevicesListActivity$ListAdapter$ViewHolder;
.super Ljava/lang/Object;
.source "DevicesListActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/freelink/DevicesListActivity$ListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ViewHolder"
.end annotation


# instance fields
.field final synthetic this$1:Lcom/igrs/freelink/DevicesListActivity$ListAdapter;

.field txt_btn:Landroid/widget/TextView;

.field txt_name:Landroid/widget/TextView;

.field txt_state:Landroid/widget/TextView;


# direct methods
.method private constructor <init>(Lcom/igrs/freelink/DevicesListActivity$ListAdapter;)V
    .locals 0

    .line 268
    iput-object p1, p0, Lcom/igrs/freelink/DevicesListActivity$ListAdapter$ViewHolder;->this$1:Lcom/igrs/freelink/DevicesListActivity$ListAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/igrs/freelink/DevicesListActivity$ListAdapter;Lcom/igrs/freelink/DevicesListActivity$1;)V
    .locals 0

    .line 268
    invoke-direct {p0, p1}, Lcom/igrs/freelink/DevicesListActivity$ListAdapter$ViewHolder;-><init>(Lcom/igrs/freelink/DevicesListActivity$ListAdapter;)V

    return-void
.end method
