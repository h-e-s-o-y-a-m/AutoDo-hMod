.class Lcom/igrs/igrsota/VersionHelper$DownloadChangeObserver;
.super Landroid/database/ContentObserver;
.source "VersionHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/igrsota/VersionHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "DownloadChangeObserver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/igrsota/VersionHelper;


# direct methods
.method public constructor <init>(Lcom/igrs/igrsota/VersionHelper;Landroid/os/Handler;)V
    .locals 0

    .line 495
    iput-object p1, p0, Lcom/igrs/igrsota/VersionHelper$DownloadChangeObserver;->this$0:Lcom/igrs/igrsota/VersionHelper;

    .line 496
    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .locals 11

    const-string v0, "downLoadedSize\uff1a"

    .line 502
    invoke-super {p0, p1}, Landroid/database/ContentObserver;->onChange(Z)V

    const/4 p1, 0x3

    new-array p1, p1, [I

    .line 503
    fill-array-data p1, :array_0

    .line 504
    new-instance v1, Landroid/app/DownloadManager$Query;

    invoke-direct {v1}, Landroid/app/DownloadManager$Query;-><init>()V

    const/4 v2, 0x1

    new-array v3, v2, [J

    iget-object v4, p0, Lcom/igrs/igrsota/VersionHelper$DownloadChangeObserver;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {v4}, Lcom/igrs/igrsota/VersionHelper;->access$800(Lcom/igrs/igrsota/VersionHelper;)J

    move-result-wide v4

    const/4 v6, 0x0

    aput-wide v4, v3, v6

    invoke-virtual {v1, v3}, Landroid/app/DownloadManager$Query;->setFilterById([J)Landroid/app/DownloadManager$Query;

    move-result-object v1

    const/4 v3, 0x0

    .line 507
    :try_start_0
    iget-object v4, p0, Lcom/igrs/igrsota/VersionHelper$DownloadChangeObserver;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {v4}, Lcom/igrs/igrsota/VersionHelper;->access$900(Lcom/igrs/igrsota/VersionHelper;)Landroid/app/DownloadManager;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/app/DownloadManager;->query(Landroid/app/DownloadManager$Query;)Landroid/database/Cursor;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v1, ""

    const/4 v4, 0x2

    const-string v5, "downloadAPK"

    if-eqz v3, :cond_0

    .line 508
    :try_start_1
    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v7

    if-eqz v7, :cond_0

    const-string v7, "status"

    .line 509
    invoke-interface {v3, v7}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v7

    .line 510
    invoke-interface {v3, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v7

    if-ne v7, v4, :cond_0

    const-string v8, "total_size"

    .line 512
    invoke-interface {v3, v8}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v8

    const-string v9, "bytes_so_far"

    .line 513
    invoke-interface {v3, v9}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v9

    .line 514
    invoke-interface {v3, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    .line 515
    invoke-interface {v3, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v9

    .line 516
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v10, "/totalSize:"

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lcom/igrs/igrsota/util/LogUtil;->w(Ljava/lang/String;Ljava/lang/String;)V

    aput v9, p1, v6

    aput v8, p1, v2

    aput v7, p1, v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_0
    if-eqz v3, :cond_1

    .line 527
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    .line 530
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "\u4e0b\u8f7d\u8fdb\u5ea6  bytesAndStatus\uff1a"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget v3, p1, v4

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lcom/igrs/igrsota/util/LogUtil;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 531
    iget-object v0, p0, Lcom/igrs/igrsota/VersionHelper$DownloadChangeObserver;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {v0}, Lcom/igrs/igrsota/VersionHelper;->access$1000(Lcom/igrs/igrsota/VersionHelper;)Lcom/igrs/igrsota/dialog/VersionDownFileDialog;

    move-result-object v0

    if-eqz v0, :cond_2

    aget v0, p1, v6

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/igrs/igrsota/VersionHelper$DownloadChangeObserver;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {v0}, Lcom/igrs/igrsota/VersionHelper;->access$400(Lcom/igrs/igrsota/VersionHelper;)D

    move-result-wide v3

    const-wide/16 v7, 0x0

    cmpl-double v0, v3, v7

    if-lez v0, :cond_2

    .line 532
    iget-object v0, p0, Lcom/igrs/igrsota/VersionHelper$DownloadChangeObserver;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {v0}, Lcom/igrs/igrsota/VersionHelper;->access$1000(Lcom/igrs/igrsota/VersionHelper;)Lcom/igrs/igrsota/dialog/VersionDownFileDialog;

    move-result-object v0

    aget v3, p1, v6

    iget-object v4, p0, Lcom/igrs/igrsota/VersionHelper$DownloadChangeObserver;->this$0:Lcom/igrs/igrsota/VersionHelper;

    invoke-static {v4}, Lcom/igrs/igrsota/VersionHelper;->access$400(Lcom/igrs/igrsota/VersionHelper;)D

    move-result-wide v7

    invoke-virtual {v0, v3, v7, v8}, Lcom/igrs/igrsota/dialog/VersionDownFileDialog;->update(ID)V

    .line 534
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "\u4e0b\u8f7d\u8fdb\u5ea6\uff1a"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget v3, p1, v6

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "/"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget p1, p1, v2

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v5, p1}, Lcom/igrs/igrsota/util/LogUtil;->w(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_0
    move-exception p1

    if-eqz v3, :cond_3

    .line 527
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    .line 529
    :cond_3
    throw p1

    :array_0
    .array-data 4
        0x0
        0x0
        0x0
    .end array-data
.end method
