.class Lcom/igrs/freelink/service/DiscoverService$3;
.super Ljava/lang/Object;
.source "DiscoverService.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/freelink/service/DiscoverService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private lock:Ljava/lang/Object;

.field final synthetic this$0:Lcom/igrs/freelink/service/DiscoverService;


# direct methods
.method constructor <init>(Lcom/igrs/freelink/service/DiscoverService;)V
    .locals 0

    .line 364
    iput-object p1, p0, Lcom/igrs/freelink/service/DiscoverService$3;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 365
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/igrs/freelink/service/DiscoverService$3;->lock:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 12

    .line 369
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/bluetooth/le/ScanResult;

    .line 370
    invoke-virtual {p1}, Landroid/bluetooth/le/ScanResult;->getDevice()Landroid/bluetooth/BluetoothDevice;

    move-result-object v0

    .line 371
    invoke-virtual {p1}, Landroid/bluetooth/le/ScanResult;->getScanRecord()Landroid/bluetooth/le/ScanRecord;

    move-result-object v1

    .line 372
    iget-object v2, p0, Lcom/igrs/freelink/service/DiscoverService$3;->lock:Ljava/lang/Object;

    monitor-enter v2

    const/4 v3, 0x0

    .line 374
    :try_start_0
    invoke-virtual {v1}, Landroid/bluetooth/le/ScanRecord;->getServiceUuids()Ljava/util/List;

    move-result-object v4

    if-eqz v4, :cond_f

    .line 376
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    const/4 v6, 0x1

    if-ge v5, v6, :cond_0

    goto/16 :goto_6

    :cond_0
    const-string v5, ""

    .line 383
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/os/ParcelUuid;

    .line 384
    invoke-virtual {v7}, Landroid/os/ParcelUuid;->toString()Ljava/lang/String;

    move-result-object v8

    const-string v9, "a6dde9"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_2

    invoke-virtual {v7}, Landroid/os/ParcelUuid;->toString()Ljava/lang/String;

    move-result-object v8

    const-string v9, "a6dde8"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_1

    .line 385
    :cond_2
    invoke-virtual {v7}, Landroid/os/ParcelUuid;->toString()Ljava/lang/String;

    move-result-object v5

    .line 389
    :cond_3
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-eqz v4, :cond_4

    .line 391
    :try_start_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    return v3

    .line 393
    :cond_4
    :try_start_2
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    .line 394
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    const-string v4, "a6dde9"

    .line 396
    invoke-virtual {v5, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    const/4 v7, 0x6

    const/4 v8, 0x5

    if-eqz v4, :cond_b

    .line 398
    invoke-virtual {v5, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    .line 399
    iget-object v5, p0, Lcom/igrs/freelink/service/DiscoverService$3;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-static {v5}, Lcom/igrs/freelink/service/DiscoverService;->access$200(Lcom/igrs/freelink/service/DiscoverService;)Ljava/nio/ByteBuffer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 400
    iget-object v5, p0, Lcom/igrs/freelink/service/DiscoverService$3;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-static {v5}, Lcom/igrs/freelink/service/DiscoverService;->access$200(Lcom/igrs/freelink/service/DiscoverService;)Ljava/nio/ByteBuffer;

    move-result-object v5

    const-string v7, "-"

    const-string v9, ""

    invoke-virtual {v4, v7, v9}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/igrs/common/HexUtil;->hexStringToBytes(Ljava/lang/String;)[B

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 401
    iget-object v4, p0, Lcom/igrs/freelink/service/DiscoverService$3;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-static {v4}, Lcom/igrs/freelink/service/DiscoverService;->access$200(Lcom/igrs/freelink/service/DiscoverService;)Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 402
    iget-object v4, p0, Lcom/igrs/freelink/service/DiscoverService$3;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-static {v4}, Lcom/igrs/freelink/service/DiscoverService;->access$200(Lcom/igrs/freelink/service/DiscoverService;)Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->get()B

    .line 406
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move v5, v8

    :goto_0
    if-ltz v5, :cond_6

    if-eqz v5, :cond_5

    const-string v7, "%02X:"

    new-array v9, v6, [Ljava/lang/Object;

    .line 409
    iget-object v10, p0, Lcom/igrs/freelink/service/DiscoverService$3;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-static {v10}, Lcom/igrs/freelink/service/DiscoverService;->access$200(Lcom/igrs/freelink/service/DiscoverService;)Ljava/nio/ByteBuffer;

    move-result-object v10

    invoke-virtual {v10}, Ljava/nio/ByteBuffer;->get()B

    move-result v10

    invoke-static {v10}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v10

    aput-object v10, v9, v3

    invoke-static {v7, v9}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_5
    const-string v7, "%02X"

    new-array v9, v6, [Ljava/lang/Object;

    .line 411
    iget-object v10, p0, Lcom/igrs/freelink/service/DiscoverService$3;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-static {v10}, Lcom/igrs/freelink/service/DiscoverService;->access$200(Lcom/igrs/freelink/service/DiscoverService;)Ljava/nio/ByteBuffer;

    move-result-object v10

    invoke-virtual {v10}, Ljava/nio/ByteBuffer;->get()B

    move-result v10

    invoke-static {v10}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v10

    aput-object v10, v9, v3

    invoke-static {v7, v9}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_1
    add-int/lit8 v5, v5, -0x1

    goto :goto_0

    .line 415
    :cond_6
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 417
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    :goto_2
    if-ltz v8, :cond_8

    if-eqz v8, :cond_7

    const-string v7, "%02X:"

    new-array v9, v6, [Ljava/lang/Object;

    .line 420
    iget-object v10, p0, Lcom/igrs/freelink/service/DiscoverService$3;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-static {v10}, Lcom/igrs/freelink/service/DiscoverService;->access$200(Lcom/igrs/freelink/service/DiscoverService;)Ljava/nio/ByteBuffer;

    move-result-object v10

    invoke-virtual {v10}, Ljava/nio/ByteBuffer;->get()B

    move-result v10

    invoke-static {v10}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v10

    aput-object v10, v9, v3

    invoke-static {v7, v9}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    :cond_7
    const-string v7, "%02X"

    new-array v9, v6, [Ljava/lang/Object;

    .line 422
    iget-object v10, p0, Lcom/igrs/freelink/service/DiscoverService$3;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-static {v10}, Lcom/igrs/freelink/service/DiscoverService;->access$200(Lcom/igrs/freelink/service/DiscoverService;)Ljava/nio/ByteBuffer;

    move-result-object v10

    invoke-virtual {v10}, Ljava/nio/ByteBuffer;->get()B

    move-result v10

    invoke-static {v10}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v10

    aput-object v10, v9, v3

    invoke-static {v7, v9}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_3
    add-int/lit8 v8, v8, -0x1

    goto :goto_2

    .line 425
    :cond_8
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 429
    iget-object v6, p0, Lcom/igrs/freelink/service/DiscoverService$3;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-static {v6}, Lcom/igrs/freelink/service/DiscoverService;->access$400(Lcom/igrs/freelink/service/DiscoverService;)Ljava/lang/Object;

    move-result-object v6

    monitor-enter v6
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 430
    :try_start_3
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v7

    iget-object v7, v7, Lcom/igrs/freelink/MyApplication;->devicesMap:Ljava/util/HashMap;

    invoke-virtual {v7, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/igrs/freelink/entity/Device;

    .line 431
    invoke-virtual {p1}, Landroid/bluetooth/le/ScanResult;->getDevice()Landroid/bluetooth/BluetoothDevice;

    move-result-object p1

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object p1

    if-nez v7, :cond_9

    .line 433
    new-instance v7, Lcom/igrs/freelink/entity/Device;

    invoke-direct {v7}, Lcom/igrs/freelink/entity/Device;-><init>()V

    .line 435
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "DiscoverService onScanResult----->"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v1}, Landroid/bluetooth/le/ScanRecord;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "\n"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    .line 436
    invoke-virtual {v1}, Landroid/bluetooth/le/ScanRecord;->getBytes()[B

    move-result-object v1

    invoke-static {v1}, Lcom/igrs/util/Common;->bytesToHex([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v8, "\nbt_name:"

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v8, "\nbt_mac:"

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v8, "\np2p_mac:"

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v8, "\n\ngetName:"

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 440
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v8, "\ngetAddress:"

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 441
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v8, "\nstate:"

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 442
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getBondState()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\ngetOperate_device:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 443
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v1

    invoke-virtual {v1}, Lcom/igrs/freelink/MyApplication;->getOperate_device()Lcom/igrs/freelink/entity/Device;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 435
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 446
    :cond_9
    iput-object p1, v7, Lcom/igrs/freelink/entity/Device;->bt_name:Ljava/lang/String;

    .line 447
    iput-object v5, v7, Lcom/igrs/freelink/entity/Device;->bt_mac:Ljava/lang/String;

    const-string p1, "00:00:00:00:00:00"

    .line 448
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_a

    const-string p1, "02:00:00:00:00:00"

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_a

    .line 449
    iput-object v4, v7, Lcom/igrs/freelink/entity/Device;->p2p_mac:Ljava/lang/String;

    .line 451
    :cond_a
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, v7, Lcom/igrs/freelink/entity/Device;->updateTime:J

    .line 453
    iget-object p1, p0, Lcom/igrs/freelink/service/DiscoverService$3;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-static {p1}, Lcom/igrs/freelink/service/DiscoverService;->access$500(Lcom/igrs/freelink/service/DiscoverService;)Ljava/util/Map;

    move-result-object p1

    iget-object v0, v7, Lcom/igrs/freelink/entity/Device;->bt_mac:Ljava/lang/String;

    invoke-interface {p1, v0, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 454
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object p1

    iget-object p1, p1, Lcom/igrs/freelink/MyApplication;->devicesMap:Ljava/util/HashMap;

    iget-object v0, v7, Lcom/igrs/freelink/entity/Device;->bt_mac:Ljava/lang/String;

    invoke-virtual {p1, v0, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 455
    invoke-static {}, Lcom/igrs/freelink/util/BluetoothConnectUtils;->getInstance()Lcom/igrs/freelink/util/BluetoothConnectUtils;

    move-result-object p1

    invoke-virtual {p1}, Lcom/igrs/freelink/util/BluetoothConnectUtils;->onCheckA2DpDevice()V

    .line 456
    monitor-exit v6

    goto/16 :goto_7

    :catchall_0
    move-exception p1

    monitor-exit v6
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p1

    :cond_b
    const-string v4, "a6dde8"

    .line 457
    invoke-virtual {v5, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_10

    .line 460
    invoke-virtual {v5, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    .line 462
    iget-object v5, p0, Lcom/igrs/freelink/service/DiscoverService$3;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-static {v5}, Lcom/igrs/freelink/service/DiscoverService;->access$200(Lcom/igrs/freelink/service/DiscoverService;)Ljava/nio/ByteBuffer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 463
    iget-object v5, p0, Lcom/igrs/freelink/service/DiscoverService$3;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-static {v5}, Lcom/igrs/freelink/service/DiscoverService;->access$200(Lcom/igrs/freelink/service/DiscoverService;)Ljava/nio/ByteBuffer;

    move-result-object v5

    const-string v7, "-"

    const-string v9, ""

    invoke-virtual {v4, v7, v9}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/igrs/common/HexUtil;->hexStringToBytes(Ljava/lang/String;)[B

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 464
    iget-object v4, p0, Lcom/igrs/freelink/service/DiscoverService$3;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-static {v4}, Lcom/igrs/freelink/service/DiscoverService;->access$200(Lcom/igrs/freelink/service/DiscoverService;)Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 465
    iget-object v4, p0, Lcom/igrs/freelink/service/DiscoverService$3;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-static {v4}, Lcom/igrs/freelink/service/DiscoverService;->access$200(Lcom/igrs/freelink/service/DiscoverService;)Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->get()B

    .line 466
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/igrs/freelink/service/DiscoverService$3;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-static {v5}, Lcom/igrs/freelink/service/DiscoverService;->access$200(Lcom/igrs/freelink/service/DiscoverService;)Ljava/nio/ByteBuffer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->get()B

    move-result v5

    and-int/lit16 v5, v5, 0xff

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/igrs/freelink/service/DiscoverService$3;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-static {v5}, Lcom/igrs/freelink/service/DiscoverService;->access$200(Lcom/igrs/freelink/service/DiscoverService;)Ljava/nio/ByteBuffer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->get()B

    move-result v5

    and-int/lit16 v5, v5, 0xff

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/igrs/freelink/service/DiscoverService$3;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-static {v5}, Lcom/igrs/freelink/service/DiscoverService;->access$200(Lcom/igrs/freelink/service/DiscoverService;)Ljava/nio/ByteBuffer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->get()B

    move-result v5

    and-int/lit16 v5, v5, 0xff

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/igrs/freelink/service/DiscoverService$3;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-static {v5}, Lcom/igrs/freelink/service/DiscoverService;->access$200(Lcom/igrs/freelink/service/DiscoverService;)Ljava/nio/ByteBuffer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->get()B

    move-result v5

    and-int/lit16 v5, v5, 0xff

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 467
    iget-object v5, p0, Lcom/igrs/freelink/service/DiscoverService$3;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-static {v5}, Lcom/igrs/freelink/service/DiscoverService;->access$200(Lcom/igrs/freelink/service/DiscoverService;)Ljava/nio/ByteBuffer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->get()B

    move-result v5

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x8

    iget-object v7, p0, Lcom/igrs/freelink/service/DiscoverService$3;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-static {v7}, Lcom/igrs/freelink/service/DiscoverService;->access$200(Lcom/igrs/freelink/service/DiscoverService;)Ljava/nio/ByteBuffer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->get()B

    move-result v7

    and-int/lit16 v7, v7, 0xff

    or-int/2addr v5, v7

    .line 468
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    :goto_4
    if-ltz v8, :cond_d

    if-eqz v8, :cond_c

    const-string v9, "%02X:"

    new-array v10, v6, [Ljava/lang/Object;

    .line 471
    iget-object v11, p0, Lcom/igrs/freelink/service/DiscoverService$3;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-static {v11}, Lcom/igrs/freelink/service/DiscoverService;->access$200(Lcom/igrs/freelink/service/DiscoverService;)Ljava/nio/ByteBuffer;

    move-result-object v11

    invoke-virtual {v11}, Ljava/nio/ByteBuffer;->get()B

    move-result v11

    invoke-static {v11}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v11

    aput-object v11, v10, v3

    invoke-static {v9, v10}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_5

    :cond_c
    const-string v9, "%02X"

    new-array v10, v6, [Ljava/lang/Object;

    .line 473
    iget-object v11, p0, Lcom/igrs/freelink/service/DiscoverService$3;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-static {v11}, Lcom/igrs/freelink/service/DiscoverService;->access$200(Lcom/igrs/freelink/service/DiscoverService;)Ljava/nio/ByteBuffer;

    move-result-object v11

    invoke-virtual {v11}, Ljava/nio/ByteBuffer;->get()B

    move-result v11

    invoke-static {v11}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v11

    aput-object v11, v10, v3

    invoke-static {v9, v10}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_5
    add-int/lit8 v8, v8, -0x1

    goto :goto_4

    .line 476
    :cond_d
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "DiscoverService"

    .line 477
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "a6dde_device ip:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ",port:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ",bt_mac:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 478
    iget-object v7, p0, Lcom/igrs/freelink/service/DiscoverService$3;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-static {v7}, Lcom/igrs/freelink/service/DiscoverService;->access$400(Lcom/igrs/freelink/service/DiscoverService;)Ljava/lang/Object;

    move-result-object v7

    monitor-enter v7
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 479
    :try_start_5
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v8

    iget-object v8, v8, Lcom/igrs/freelink/MyApplication;->devicesMap:Ljava/util/HashMap;

    invoke-virtual {v8, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/igrs/freelink/entity/Device;

    .line 480
    invoke-virtual {p1}, Landroid/bluetooth/le/ScanResult;->getDevice()Landroid/bluetooth/BluetoothDevice;

    move-result-object p1

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object p1

    if-nez v8, :cond_e

    .line 482
    new-instance v8, Lcom/igrs/freelink/entity/Device;

    invoke-direct {v8}, Lcom/igrs/freelink/entity/Device;-><init>()V

    .line 484
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "DiscoverService onScanResult----->"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v1}, Landroid/bluetooth/le/ScanRecord;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "\n"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 485
    invoke-virtual {v1}, Landroid/bluetooth/le/ScanRecord;->getBytes()[B

    move-result-object v1

    invoke-static {v1}, Lcom/igrs/util/Common;->bytesToHex([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v9, "\nbt_name:"

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v9, "\nbt_mac:"

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v9, "\n\ngetName:"

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 488
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v9, "\ngetAddress:"

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 489
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v9, "\nstate:"

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 490
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getBondState()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\ngetOperate_device:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 491
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object v1

    invoke-virtual {v1}, Lcom/igrs/freelink/MyApplication;->getOperate_device()Lcom/igrs/freelink/entity/Device;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 484
    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 494
    :cond_e
    iput-object p1, v8, Lcom/igrs/freelink/entity/Device;->bt_name:Ljava/lang/String;

    .line 495
    iput-object v6, v8, Lcom/igrs/freelink/entity/Device;->bt_mac:Ljava/lang/String;

    .line 496
    iput v5, v8, Lcom/igrs/freelink/entity/Device;->port:I

    .line 497
    iput-object v4, v8, Lcom/igrs/freelink/entity/Device;->ip:Ljava/lang/String;

    .line 498
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, v8, Lcom/igrs/freelink/entity/Device;->updateTime:J

    .line 500
    iget-object p1, p0, Lcom/igrs/freelink/service/DiscoverService$3;->this$0:Lcom/igrs/freelink/service/DiscoverService;

    invoke-static {p1}, Lcom/igrs/freelink/service/DiscoverService;->access$500(Lcom/igrs/freelink/service/DiscoverService;)Ljava/util/Map;

    move-result-object p1

    iget-object v0, v8, Lcom/igrs/freelink/entity/Device;->bt_mac:Ljava/lang/String;

    invoke-interface {p1, v0, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 501
    invoke-static {}, Lcom/igrs/freelink/MyApplication;->getInstance()Lcom/igrs/freelink/MyApplication;

    move-result-object p1

    iget-object p1, p1, Lcom/igrs/freelink/MyApplication;->devicesMap:Ljava/util/HashMap;

    iget-object v0, v8, Lcom/igrs/freelink/entity/Device;->bt_mac:Ljava/lang/String;

    invoke-virtual {p1, v0, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 502
    monitor-exit v7

    goto :goto_7

    :catchall_1
    move-exception p1

    monitor-exit v7
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :try_start_6
    throw p1
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 378
    :cond_f
    :goto_6
    :try_start_7
    monitor-exit v2

    return v3

    :catchall_2
    move-exception p1

    goto :goto_8

    :catch_0
    move-exception p1

    .line 506
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 507
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " DiscoverService e:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 509
    :cond_10
    :goto_7
    monitor-exit v2

    return v3

    :goto_8
    monitor-exit v2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    throw p1
.end method
