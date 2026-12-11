.class Lcom/igrs/freelink/service/DiscoverService$2;
.super Landroid/bluetooth/le/ScanCallback;
.source "DiscoverService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/freelink/service/DiscoverService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/freelink/service/DiscoverService;


# direct methods
.method constructor <init>(Lcom/igrs/freelink/service/DiscoverService;)V
    .locals 0

    .line 269
    iput-object p1, p0, Lcom/igrs/freelink/service/DiscoverService$2;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-direct {p0}, Landroid/bluetooth/le/ScanCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onBatchScanResults(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/bluetooth/le/ScanResult;",
            ">;)V"
        }
    .end annotation

    .line 303
    invoke-super {p0, p1}, Landroid/bluetooth/le/ScanCallback;->onBatchScanResults(Ljava/util/List;)V

    .line 304
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/bluetooth/le/ScanResult;

    const/4 v1, 0x1

    .line 305
    invoke-virtual {p0, v1, v0}, Lcom/igrs/freelink/service/DiscoverService$2;->onScanResult(ILandroid/bluetooth/le/ScanResult;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public onScanFailed(I)V
    .locals 2

    .line 272
    invoke-super {p0, p1}, Landroid/bluetooth/le/ScanCallback;->onScanFailed(I)V

    const/4 v0, 0x2

    if-eq p1, v0, :cond_2

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1

    const/4 v0, 0x4

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "DiscoverService-->onScanFailed->errorCode=4;Fails to start power optimized scan as this feature is not supported"

    .line 284
    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    const-string v0, "DiscoverService-->onScanFailed->errorCode=3;Fails to start scan due an internal error->"

    .line 281
    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    const-string v0, "DiscoverService-->onScanFailed->errorCode=2;Fails to start scan as app cannot be registered.->"

    .line 278
    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    :goto_0
    const/4 v0, 0x1

    if-eq p1, v0, :cond_4

    const/4 p1, 0x0

    .line 291
    :try_start_0
    iget-object v0, p0, Lcom/igrs/freelink/service/DiscoverService$2;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-static {v0}, Lcom/igrs/freelink/service/DiscoverService;->access$000(Lcom/igrs/freelink/service/DiscoverService;)Landroid/bluetooth/le/BluetoothLeScanner;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 292
    iget-object v0, p0, Lcom/igrs/freelink/service/DiscoverService$2;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-static {v0}, Lcom/igrs/freelink/service/DiscoverService;->access$000(Lcom/igrs/freelink/service/DiscoverService;)Landroid/bluetooth/le/BluetoothLeScanner;

    move-result-object v0

    iget-object v1, p0, Lcom/igrs/freelink/service/DiscoverService$2;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-static {v1}, Lcom/igrs/freelink/service/DiscoverService;->access$100(Lcom/igrs/freelink/service/DiscoverService;)Landroid/bluetooth/le/ScanCallback;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/bluetooth/le/BluetoothLeScanner;->stopScan(Landroid/bluetooth/le/ScanCallback;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    .line 296
    iget-object v1, p0, Lcom/igrs/freelink/service/DiscoverService$2;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-static {v1, p1}, Lcom/igrs/freelink/service/DiscoverService;->access$002(Lcom/igrs/freelink/service/DiscoverService;Landroid/bluetooth/le/BluetoothLeScanner;)Landroid/bluetooth/le/BluetoothLeScanner;

    .line 297
    throw v0

    .line 296
    :catch_0
    :cond_3
    :goto_1
    iget-object v0, p0, Lcom/igrs/freelink/service/DiscoverService$2;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-static {v0, p1}, Lcom/igrs/freelink/service/DiscoverService;->access$002(Lcom/igrs/freelink/service/DiscoverService;Landroid/bluetooth/le/BluetoothLeScanner;)Landroid/bluetooth/le/BluetoothLeScanner;

    :cond_4
    return-void
.end method

.method public onScanResult(ILandroid/bluetooth/le/ScanResult;)V
    .locals 9

    const-string v0, "DiscoverService->ibeacon->scanRecord:"

    const-string v1, "DiscoverService->ibeacon->name:"

    .line 311
    invoke-super {p0, p1, p2}, Landroid/bluetooth/le/ScanCallback;->onScanResult(ILandroid/bluetooth/le/ScanResult;)V

    .line 313
    :try_start_0
    invoke-virtual {p2}, Landroid/bluetooth/le/ScanResult;->getScanRecord()Landroid/bluetooth/le/ScanRecord;

    move-result-object p1

    const/16 v2, 0x4c

    .line 314
    invoke-virtual {p1, v2}, Landroid/bluetooth/le/ScanRecord;->getManufacturerSpecificData(I)[B

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_4

    .line 315
    array-length v4, v2

    if-lez v4, :cond_4

    .line 316
    invoke-virtual {p2}, Landroid/bluetooth/le/ScanResult;->getDevice()Landroid/bluetooth/BluetoothDevice;

    move-result-object v4

    .line 317
    invoke-virtual {v4}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v5

    .line 318
    invoke-virtual {v4}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v6

    .line 319
    invoke-static {v2}, Lcom/igrs/common/HexUtil;->formatHexString([B)Ljava/lang/String;

    move-result-object v7

    const-string v8, "0215"

    .line 321
    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_4

    .line 322
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " mac:"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " state:"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v4}, Landroid/bluetooth/BluetoothDevice;->getBondState()I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "\n ibconeStr:"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 323
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/bluetooth/le/ScanRecord;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 325
    iget-object p1, p0, Lcom/igrs/freelink/service/DiscoverService$2;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-static {p1}, Lcom/igrs/freelink/service/DiscoverService;->access$200(Lcom/igrs/freelink/service/DiscoverService;)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 326
    iget-object p1, p0, Lcom/igrs/freelink/service/DiscoverService$2;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-static {p1}, Lcom/igrs/freelink/service/DiscoverService;->access$200(Lcom/igrs/freelink/service/DiscoverService;)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 327
    iget-object p1, p0, Lcom/igrs/freelink/service/DiscoverService$2;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-static {p1}, Lcom/igrs/freelink/service/DiscoverService;->access$200(Lcom/igrs/freelink/service/DiscoverService;)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 329
    iget-object p1, p0, Lcom/igrs/freelink/service/DiscoverService$2;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-static {p1}, Lcom/igrs/freelink/service/DiscoverService;->access$200(Lcom/igrs/freelink/service/DiscoverService;)Ljava/nio/ByteBuffer;

    move-result-object p1

    const/16 v0, 0xc

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 330
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x5

    :goto_0
    const-string v1, "%02X:"

    const-string v2, "%02X"

    const/4 v4, 0x1

    if-ltz v0, :cond_1

    if-eqz v0, :cond_0

    :try_start_1
    new-array v2, v4, [Ljava/lang/Object;

    .line 333
    iget-object v4, p0, Lcom/igrs/freelink/service/DiscoverService$2;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-static {v4}, Lcom/igrs/freelink/service/DiscoverService;->access$200(Lcom/igrs/freelink/service/DiscoverService;)Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->get()B

    move-result v4

    invoke-static {v4}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_0
    new-array v1, v4, [Ljava/lang/Object;

    .line 335
    iget-object v4, p0, Lcom/igrs/freelink/service/DiscoverService$2;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-static {v4}, Lcom/igrs/freelink/service/DiscoverService;->access$200(Lcom/igrs/freelink/service/DiscoverService;)Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->get()B

    move-result v4

    invoke-static {v4}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v4

    aput-object v4, v1, v3

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_1
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 339
    :cond_1
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 340
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v5, 0x3

    :goto_2
    if-ltz v5, :cond_3

    if-eqz v5, :cond_2

    new-array v6, v4, [Ljava/lang/Object;

    .line 344
    iget-object v7, p0, Lcom/igrs/freelink/service/DiscoverService$2;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-static {v7}, Lcom/igrs/freelink/service/DiscoverService;->access$200(Lcom/igrs/freelink/service/DiscoverService;)Ljava/nio/ByteBuffer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->get()B

    move-result v7

    invoke-static {v7}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v7

    aput-object v7, v6, v3

    invoke-static {v1, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    :cond_2
    new-array v6, v4, [Ljava/lang/Object;

    .line 346
    iget-object v7, p0, Lcom/igrs/freelink/service/DiscoverService$2;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-static {v7}, Lcom/igrs/freelink/service/DiscoverService;->access$200(Lcom/igrs/freelink/service/DiscoverService;)Ljava/nio/ByteBuffer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->get()B

    move-result v7

    invoke-static {v7}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v7

    aput-object v7, v6, v3

    invoke-static {v2, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_3
    add-int/lit8 v5, v5, -0x1

    goto :goto_2

    .line 349
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 350
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "DiscoverService->ibeacon->myMac:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ",carMac:"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->d(Ljava/lang/String;)V

    .line 354
    :cond_4
    invoke-virtual {p2}, Landroid/bluetooth/le/ScanResult;->getScanRecord()Landroid/bluetooth/le/ScanRecord;

    move-result-object p1

    if-eqz p1, :cond_5

    invoke-virtual {p2}, Landroid/bluetooth/le/ScanResult;->getScanRecord()Landroid/bluetooth/le/ScanRecord;

    move-result-object p1

    invoke-virtual {p1}, Landroid/bluetooth/le/ScanRecord;->getServiceUuids()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_5

    invoke-virtual {p2}, Landroid/bluetooth/le/ScanResult;->getScanRecord()Landroid/bluetooth/le/ScanRecord;

    move-result-object p1

    invoke-virtual {p1}, Landroid/bluetooth/le/ScanRecord;->getServiceUuids()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_5

    .line 355
    iget-object p1, p0, Lcom/igrs/freelink/service/DiscoverService$2;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-static {p1}, Lcom/igrs/freelink/service/DiscoverService;->access$300(Lcom/igrs/freelink/service/DiscoverService;)Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lcom/igrs/freelink/service/DiscoverService$2;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-static {v0}, Lcom/igrs/freelink/service/DiscoverService;->access$300(Lcom/igrs/freelink/service/DiscoverService;)Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v3, p2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_4

    :catch_0
    move-exception p1

    .line 358
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_5
    :goto_4
    return-void
.end method
