.class Lcom/igrs/freelink/DevicesListActivity$ListAdapter;
.super Landroid/widget/BaseAdapter;
.source "DevicesListActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/freelink/DevicesListActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ListAdapter"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/igrs/freelink/DevicesListActivity$ListAdapter$ViewHolder;
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/freelink/DevicesListActivity;


# direct methods
.method constructor <init>(Lcom/igrs/freelink/DevicesListActivity;)V
    .locals 0

    .line 171
    iput-object p1, p0, Lcom/igrs/freelink/DevicesListActivity$ListAdapter;->this$0:Lcom/igrs/freelink/DevicesListActivity;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 175
    iget-object v0, p0, Lcom/igrs/freelink/DevicesListActivity$ListAdapter;->this$0:Lcom/igrs/freelink/DevicesListActivity;

    iget-object v0, v0, Lcom/igrs/freelink/DevicesListActivity;->list:Ljava/util/List;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/igrs/freelink/DevicesListActivity$ListAdapter;->this$0:Lcom/igrs/freelink/DevicesListActivity;

    iget-object v0, v0, Lcom/igrs/freelink/DevicesListActivity;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    :goto_0
    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 180
    iget-object v0, p0, Lcom/igrs/freelink/DevicesListActivity$ListAdapter;->this$0:Lcom/igrs/freelink/DevicesListActivity;

    iget-object v0, v0, Lcom/igrs/freelink/DevicesListActivity;->list:Ljava/util/List;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/igrs/freelink/DevicesListActivity$ListAdapter;->this$0:Lcom/igrs/freelink/DevicesListActivity;

    iget-object v0, v0, Lcom/igrs/freelink/DevicesListActivity;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 5

    const/16 p3, 0x8

    const/4 v0, 0x0

    if-nez p2, :cond_0

    .line 192
    iget-object p2, p0, Lcom/igrs/freelink/DevicesListActivity$ListAdapter;->this$0:Lcom/igrs/freelink/DevicesListActivity;

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v1, 0x7f0b004a

    invoke-virtual {p2, v1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 194
    new-instance v1, Lcom/igrs/freelink/DevicesListActivity$ListAdapter$ViewHolder;

    invoke-direct {v1, p0, v0}, Lcom/igrs/freelink/DevicesListActivity$ListAdapter$ViewHolder;-><init>(Lcom/igrs/freelink/DevicesListActivity$ListAdapter;Lcom/igrs/freelink/DevicesListActivity$1;)V

    const v2, 0x7f08023f

    .line 195
    invoke-virtual {p2, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v1, Lcom/igrs/freelink/DevicesListActivity$ListAdapter$ViewHolder;->txt_name:Landroid/widget/TextView;

    const v2, 0x7f080246

    .line 196
    invoke-virtual {p2, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v1, Lcom/igrs/freelink/DevicesListActivity$ListAdapter$ViewHolder;->txt_state:Landroid/widget/TextView;

    const v2, 0x7f08023a

    .line 197
    invoke-virtual {p2, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v1, Lcom/igrs/freelink/DevicesListActivity$ListAdapter$ViewHolder;->txt_btn:Landroid/widget/TextView;

    .line 198
    iget-object v2, v1, Lcom/igrs/freelink/DevicesListActivity$ListAdapter$ViewHolder;->txt_state:Landroid/widget/TextView;

    invoke-virtual {v2, p3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 199
    invoke-virtual {p2, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 201
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/igrs/freelink/DevicesListActivity$ListAdapter$ViewHolder;

    .line 203
    :goto_0
    iget-object v2, p0, Lcom/igrs/freelink/DevicesListActivity$ListAdapter;->this$0:Lcom/igrs/freelink/DevicesListActivity;

    iget-object v2, v2, Lcom/igrs/freelink/DevicesListActivity;->list:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/igrs/freelink/entity/Device;

    .line 205
    iget-object v2, v1, Lcom/igrs/freelink/DevicesListActivity$ListAdapter$ViewHolder;->txt_name:Landroid/widget/TextView;

    iget-object v3, p1, Lcom/igrs/freelink/entity/Device;->bt_name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 207
    iget-object v2, v1, Lcom/igrs/freelink/DevicesListActivity$ListAdapter$ViewHolder;->txt_btn:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/igrs/freelink/DevicesListActivity$ListAdapter;->this$0:Lcom/igrs/freelink/DevicesListActivity;

    const v4, 0x7f0f0038

    invoke-virtual {v3, v4}, Lcom/igrs/freelink/DevicesListActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 209
    new-instance v2, Lcom/igrs/freelink/DevicesListActivity$ListAdapter$1;

    invoke-direct {v2, p0, p1}, Lcom/igrs/freelink/DevicesListActivity$ListAdapter$1;-><init>(Lcom/igrs/freelink/DevicesListActivity$ListAdapter;Lcom/igrs/freelink/entity/Device;)V

    invoke-virtual {p2, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 232
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v2

    iget-object v2, v2, Lcom/igrs/freelink/MyApplication;->a2dpDevices:Landroid/bluetooth/BluetoothDevice;

    if-eqz v2, :cond_1

    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v2

    iget-object v2, v2, Lcom/igrs/freelink/MyApplication;->a2dpDevices:Landroid/bluetooth/BluetoothDevice;

    invoke-virtual {v2}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v2

    iget-object p1, p1, Lcom/igrs/freelink/entity/Device;->bt_mac:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 233
    iget-object p1, v1, Lcom/igrs/freelink/DevicesListActivity$ListAdapter$ViewHolder;->txt_btn:Landroid/widget/TextView;

    const/4 p3, 0x0

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_1

    .line 235
    :cond_1
    iget-object p1, v1, Lcom/igrs/freelink/DevicesListActivity$ListAdapter$ViewHolder;->txt_btn:Landroid/widget/TextView;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 236
    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :goto_1
    return-object p2
.end method
