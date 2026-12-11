.class public Lcom/igrs/common/AppConfigure;
.super Ljava/lang/Object;
.source "AppConfigure.java"


# static fields
.field private static final BLUETOOTH_NAME:Ljava/lang/String; = "bluetooth_name"

.field private static final DEFAULT_MAC:Ljava/lang/String; = "00:00:00:00:00:00"

.field private static final SP_BT_MAC:Ljava/lang/String; = "bt_mac"

.field private static final SP_BT_MAC2:Ljava/lang/String; = "bt_mac2"

.field private static androidId:Ljava/lang/String; = null

.field private static volatile application:Landroid/app/Application; = null

.field private static isStartAp:Z = false

.field private static localIp:Ljava/lang/String; = ""


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static boundResult(Ljava/lang/String;)V
    .locals 2

    const-string v0, "00:00:00:00:00:00"

    .line 204
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 205
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "BtSocket boundResult-----mac is null test:"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v0, Ljava/lang/Exception;

    const-string v1, "test"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    return-void

    .line 208
    :cond_0
    sget-object v0, Lcom/igrs/common/PreferenceUtils;->INSTANCE:Lcom/igrs/common/PreferenceUtils;

    const-string v1, "bt_mac"

    invoke-virtual {v0, v1, p0}, Lcom/igrs/common/PreferenceUtils;->commitString(Ljava/lang/String;Ljava/lang/String;)Z

    return-void
.end method

.method public static declared-synchronized configure(Landroid/app/Application;)V
    .locals 1

    const-class v0, Lcom/igrs/common/AppConfigure;

    monitor-enter v0

    .line 34
    :try_start_0
    sput-object p0, Lcom/igrs/common/AppConfigure;->application:Landroid/app/Application;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 35
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static createBond(Landroid/bluetooth/BluetoothDevice;)Z
    .locals 8

    const-string v0, "createBond(1) result false, retry createBond() result:"

    const-string v1, "\u914d\u5bf9\u201c"

    const-string v2, "createBond old getBondState:"

    const/4 v3, 0x0

    if-nez p0, :cond_0

    return v3

    .line 326
    :cond_0
    :try_start_0
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v4

    invoke-virtual {v4}, Landroid/bluetooth/BluetoothAdapter;->isDiscovering()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 327
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v4

    invoke-virtual {v4}, Landroid/bluetooth/BluetoothAdapter;->cancelDiscovery()Z

    .line 329
    :cond_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/bluetooth/BluetoothDevice;->getBondState()I

    move-result v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 330
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v4, "createBond"

    const/4 v5, 0x1

    new-array v6, v5, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v6, v3

    invoke-virtual {v2, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v4, v5, [Ljava/lang/Object;

    .line 331
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v3

    invoke-virtual {v2, p0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    .line 332
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "\u201d "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "createBond(1) result:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    if-nez v2, :cond_2

    .line 334
    invoke-virtual {p0}, Landroid/bluetooth/BluetoothDevice;->createBond()Z

    move-result v2

    .line 335
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    return v2

    :catch_0
    move-exception v0

    .line 339
    invoke-virtual {p0}, Landroid/bluetooth/BluetoothDevice;->createBond()Z

    move-result p0

    .line 340
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "createBond(1) has been failed. "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " createBond() result:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    return p0
.end method

.method public static getAndroidID()Ljava/lang/String;
    .locals 2

    .line 214
    sget-object v0, Lcom/igrs/common/AppConfigure;->androidId:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 216
    :try_start_0
    sget-object v0, Lcom/igrs/common/AppConfigure;->application:Landroid/app/Application;

    invoke-virtual {v0}, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "android_id"

    invoke-static {v0, v1}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/igrs/common/AppConfigure;->androidId:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string v0, ""

    .line 218
    sput-object v0, Lcom/igrs/common/AppConfigure;->androidId:Ljava/lang/String;

    .line 221
    :cond_0
    :goto_0
    sget-object v0, Lcom/igrs/common/AppConfigure;->androidId:Ljava/lang/String;

    return-object v0
.end method

.method public static getAppName()Ljava/lang/String;
    .locals 3

    .line 354
    invoke-static {}, Lcom/igrs/common/AppConfigure;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 356
    :try_start_0
    invoke-static {}, Lcom/igrs/common/AppConfigure;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const/16 v2, 0x80

    invoke-virtual {v1, v0, v2}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    .line 357
    invoke-static {}, Lcom/igrs/common/AppConfigure;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v0

    const-string v1, "AppName"

    .line 358
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 359
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 361
    invoke-virtual {v0}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V

    const-string v0, "\u4eab\u5c4f"

    return-object v0
.end method

.method public static getAppVersionCode()I
    .locals 3

    .line 272
    :try_start_0
    invoke-static {}, Lcom/igrs/common/AppConfigure;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 274
    invoke-static {}, Lcom/igrs/common/AppConfigure;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    .line 275
    iget v0, v0, Landroid/content/pm/PackageInfo;->versionCode:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static getAppVersionName()Ljava/lang/String;
    .locals 3

    .line 260
    :try_start_0
    invoke-static {}, Lcom/igrs/common/AppConfigure;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 262
    invoke-static {}, Lcom/igrs/common/AppConfigure;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    .line 263
    iget-object v0, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string v0, ""

    :goto_0
    return-object v0
.end method

.method public static getApplication()Landroid/app/Application;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/app/Application;",
            ">()TT;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 39
    :try_start_0
    sget-object v1, Lcom/igrs/common/AppConfigure;->application:Landroid/app/Application;

    if-nez v1, :cond_1

    .line 40
    const-class v1, Lcom/igrs/common/AppConfigure;

    monitor-enter v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 41
    :try_start_1
    sget-object v2, Lcom/igrs/common/AppConfigure;->application:Landroid/app/Application;

    if-nez v2, :cond_0

    const-string v2, "android.app.ActivityThread"

    .line 42
    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "currentActivityThread"

    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Class;

    .line 43
    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 44
    move-object v5, v0

    check-cast v5, [Ljava/lang/Object;

    invoke-virtual {v3, v0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    const-string v5, "mInitialApplication"

    .line 45
    invoke-virtual {v2, v5}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    const/4 v6, 0x1

    .line 46
    invoke-virtual {v5, v6}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 47
    invoke-virtual {v5, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/app/Application;

    sput-object v5, Lcom/igrs/common/AppConfigure;->application:Landroid/app/Application;

    .line 48
    sget-object v5, Lcom/igrs/common/AppConfigure;->application:Landroid/app/Application;

    if-nez v5, :cond_0

    const-string v5, "getApplication"

    new-array v4, v4, [Ljava/lang/Class;

    .line 49
    invoke-virtual {v2, v5, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 50
    move-object v4, v0

    check-cast v4, [Ljava/lang/Object;

    invoke-virtual {v2, v3, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/Application;

    sput-object v2, Lcom/igrs/common/AppConfigure;->application:Landroid/app/Application;

    .line 53
    :cond_0
    monitor-exit v1

    goto :goto_0

    :catchall_0
    move-exception v2

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v2

    .line 56
    :cond_1
    :goto_0
    sget-object v0, Lcom/igrs/common/AppConfigure;->application:Landroid/app/Application;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return-object v0

    :catch_0
    move-exception v1

    .line 58
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    return-object v0
.end method

.method public static getApplicationContext()Landroid/content/Context;
    .locals 1

    .line 69
    invoke-static {}, Lcom/igrs/common/AppConfigure;->getApplication()Landroid/app/Application;

    move-result-object v0

    return-object v0
.end method

.method public static getBtMac()Ljava/lang/String;
    .locals 3

    .line 78
    sget-object v0, Lcom/igrs/common/PreferenceUtils;->INSTANCE:Lcom/igrs/common/PreferenceUtils;

    const-string v1, "bt_mac"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lcom/igrs/common/PreferenceUtils;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 83
    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getBtName()Ljava/lang/String;
    .locals 4

    const-string v0, "getBtName name="

    .line 108
    sget-object v1, Lcom/igrs/common/PreferenceUtils;->INSTANCE:Lcom/igrs/common/PreferenceUtils;

    const-string v2, "bt_name"

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Lcom/igrs/common/PreferenceUtils;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 109
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 111
    :try_start_0
    invoke-static {}, Lcom/igrs/common/AppConfigure;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "bluetooth_name"

    invoke-static {v1, v2}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 112
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 114
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 116
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getBtName name= e:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    move-object v1, v3

    .line 120
    :cond_0
    :goto_0
    :try_start_1
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 121
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    .line 122
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->getName()Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    move-object v3, v0

    goto :goto_1

    :cond_1
    move-object v3, v1

    goto :goto_1

    .line 126
    :catch_1
    :try_start_2
    sget-object v3, Landroid/os/Build;->DEVICE:Ljava/lang/String;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 132
    :catch_2
    :goto_1
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x4

    .line 133
    invoke-static {v0}, Lcom/igrs/common/Temp;->randomStr(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v3

    .line 134
    invoke-static {v3}, Lcom/igrs/common/AppConfigure;->setBtName(Ljava/lang/String;)V

    :cond_2
    return-object v3
.end method

.method public static getContext()Landroid/content/Context;
    .locals 1

    .line 65
    invoke-static {}, Lcom/igrs/common/AppConfigure;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    return-object v0
.end method

.method public static getDeviceId()Ljava/lang/String;
    .locals 3

    .line 230
    invoke-static {}, Lcom/igrs/common/AppConfigure;->getAndroidID()Ljava/lang/String;

    move-result-object v0

    .line 231
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 232
    invoke-static {}, Lcom/igrs/common/AppConfigure;->getFakeBtMac()Ljava/lang/String;

    move-result-object v0

    const-string v1, ":"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 234
    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/HexUtil;->encodeHexStr([B)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/16 v2, 0xc

    .line 235
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getFakeBtMac()Ljava/lang/String;
    .locals 3

    .line 92
    sget-object v0, Lcom/igrs/common/PreferenceUtils;->INSTANCE:Lcom/igrs/common/PreferenceUtils;

    const-string v1, ""

    const-string v2, "bt_mac2"

    invoke-virtual {v0, v2, v1}, Lcom/igrs/common/PreferenceUtils;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 93
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 94
    invoke-static {}, Lcom/igrs/common/Temp;->randomMacAddress()Ljava/lang/String;

    move-result-object v0

    .line 95
    sget-object v1, Lcom/igrs/common/PreferenceUtils;->INSTANCE:Lcom/igrs/common/PreferenceUtils;

    invoke-virtual {v1, v2, v0}, Lcom/igrs/common/PreferenceUtils;->commitString(Ljava/lang/String;Ljava/lang/String;)Z

    .line 97
    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getHotName()Ljava/lang/String;
    .locals 3

    .line 152
    sget-object v0, Lcom/igrs/common/PreferenceUtils;->INSTANCE:Lcom/igrs/common/PreferenceUtils;

    const-string v1, "hot_name"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lcom/igrs/common/PreferenceUtils;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 153
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 154
    invoke-static {}, Lcom/igrs/common/AppConfigure;->getDeviceId()Ljava/lang/String;

    move-result-object v0

    :cond_0
    return-object v0
.end method

.method public static getHotPwd()Ljava/lang/String;
    .locals 3

    .line 160
    sget-object v0, Lcom/igrs/common/PreferenceUtils;->INSTANCE:Lcom/igrs/common/PreferenceUtils;

    const-string v1, "hot_pwd"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lcom/igrs/common/PreferenceUtils;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 161
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v0, "12345678"

    :cond_0
    return-object v0
.end method

.method public static getLocalIp()Ljava/lang/String;
    .locals 1

    .line 240
    sget-object v0, Lcom/igrs/common/AppConfigure;->localIp:Ljava/lang/String;

    return-object v0
.end method

.method public static getLockPwd()Ljava/lang/String;
    .locals 3

    .line 371
    sget-object v0, Lcom/igrs/common/PreferenceUtils;->INSTANCE:Lcom/igrs/common/PreferenceUtils;

    const-string v1, "lock_pwd"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lcom/igrs/common/PreferenceUtils;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getP2pMac()Ljava/lang/String;
    .locals 3

    .line 191
    sget-object v0, Lcom/igrs/common/PreferenceUtils;->INSTANCE:Lcom/igrs/common/PreferenceUtils;

    const-string v1, "p2p_mac"

    const-string v2, "00:00:00:00:00:00"

    invoke-virtual {v0, v1, v2}, Lcom/igrs/common/PreferenceUtils;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getPort()I
    .locals 3

    .line 245
    sget-object v0, Lcom/igrs/common/PreferenceUtils;->INSTANCE:Lcom/igrs/common/PreferenceUtils;

    const-string v1, "DEV_PORT"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/igrs/common/PreferenceUtils;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public static get_moon()Z
    .locals 3

    .line 346
    sget-object v0, Lcom/igrs/common/PreferenceUtils;->INSTANCE:Lcom/igrs/common/PreferenceUtils;

    const-string v1, "moon"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/igrs/common/PreferenceUtils;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public static isConnectHot()Z
    .locals 3

    .line 183
    sget-object v0, Lcom/igrs/common/PreferenceUtils;->INSTANCE:Lcom/igrs/common/PreferenceUtils;

    const-string v1, "hot_connect"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/igrs/common/PreferenceUtils;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public static isHotOpen()Z
    .locals 3

    .line 168
    sget-object v0, Lcom/igrs/common/PreferenceUtils;->INSTANCE:Lcom/igrs/common/PreferenceUtils;

    const-string v1, "hot_open"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/igrs/common/PreferenceUtils;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public static isIsStartAp()Z
    .locals 1

    .line 28
    sget-boolean v0, Lcom/igrs/common/AppConfigure;->isStartAp:Z

    return v0
.end method

.method public static removeBond(Landroid/bluetooth/BluetoothDevice;)Z
    .locals 7

    const-string v0, "removeBond\u201c"

    const-string v1, "removeBond->e"

    if-eqz p0, :cond_0

    .line 302
    invoke-virtual {p0}, Landroid/bluetooth/BluetoothDevice;->getBondState()I

    move-result v2

    const/16 v3, 0xc

    if-ne v2, v3, :cond_0

    const/4 v2, 0x0

    .line 306
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "removeBond"

    const/4 v5, 0x0

    move-object v6, v5

    check-cast v6, [Ljava/lang/Class;

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 307
    move-object v4, v5

    check-cast v4, [Ljava/lang/Object;

    invoke-virtual {v3, p0, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    .line 308
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\u201d result:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v2

    :catch_0
    move-exception p0

    .line 310
    :try_start_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    return v2

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public static setBtName(Ljava/lang/String;)V
    .locals 2

    .line 140
    sget-object v0, Lcom/igrs/common/PreferenceUtils;->INSTANCE:Lcom/igrs/common/PreferenceUtils;

    const-string v1, "bt_name"

    invoke-virtual {v0, v1, p0}, Lcom/igrs/common/PreferenceUtils;->applyString(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static setHotName(Ljava/lang/String;)V
    .locals 2

    .line 144
    sget-object v0, Lcom/igrs/common/PreferenceUtils;->INSTANCE:Lcom/igrs/common/PreferenceUtils;

    const-string v1, "hot_name"

    invoke-virtual {v0, v1, p0}, Lcom/igrs/common/PreferenceUtils;->applyString(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static setHotPwd(Ljava/lang/String;)V
    .locals 2

    .line 148
    sget-object v0, Lcom/igrs/common/PreferenceUtils;->INSTANCE:Lcom/igrs/common/PreferenceUtils;

    const-string v1, "hot_pwd"

    invoke-virtual {v0, v1, p0}, Lcom/igrs/common/PreferenceUtils;->applyString(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static setIsConnectHot(Z)V
    .locals 2

    .line 187
    sget-object v0, Lcom/igrs/common/PreferenceUtils;->INSTANCE:Lcom/igrs/common/PreferenceUtils;

    const-string v1, "hot_connect"

    invoke-virtual {v0, v1, p0}, Lcom/igrs/common/PreferenceUtils;->applyBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public static setIsOpenHot(Z)V
    .locals 2

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    .line 173
    sput-boolean v0, Lcom/igrs/common/AppConfigure;->isStartAp:Z

    .line 175
    :cond_0
    sget-object v0, Lcom/igrs/common/PreferenceUtils;->INSTANCE:Lcom/igrs/common/PreferenceUtils;

    const-string v1, "hot_open"

    invoke-virtual {v0, v1, p0}, Lcom/igrs/common/PreferenceUtils;->applyBoolean(Ljava/lang/String;Z)V

    if-nez p0, :cond_1

    const-string p0, ""

    .line 177
    invoke-static {p0}, Lcom/igrs/common/AppConfigure;->setHotName(Ljava/lang/String;)V

    .line 178
    invoke-static {p0}, Lcom/igrs/common/AppConfigure;->setHotPwd(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public static setLocalIp(Ljava/lang/String;)V
    .locals 0

    .line 254
    sput-object p0, Lcom/igrs/common/AppConfigure;->localIp:Ljava/lang/String;

    return-void
.end method

.method public static setLockPwd(Ljava/lang/String;)V
    .locals 2

    .line 367
    sget-object v0, Lcom/igrs/common/PreferenceUtils;->INSTANCE:Lcom/igrs/common/PreferenceUtils;

    const-string v1, "lock_pwd"

    invoke-virtual {v0, v1, p0}, Lcom/igrs/common/PreferenceUtils;->applyString(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static setP2PMac(Ljava/lang/String;)V
    .locals 2

    .line 195
    sget-object v0, Lcom/igrs/common/PreferenceUtils;->INSTANCE:Lcom/igrs/common/PreferenceUtils;

    const-string v1, "p2p_mac"

    invoke-virtual {v0, v1, p0}, Lcom/igrs/common/PreferenceUtils;->applyString(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static setPort(I)V
    .locals 2

    .line 249
    sget-object v0, Lcom/igrs/common/PreferenceUtils;->INSTANCE:Lcom/igrs/common/PreferenceUtils;

    const-string v1, "DEV_PORT"

    invoke-virtual {v0, v1, p0}, Lcom/igrs/common/PreferenceUtils;->applyInt(Ljava/lang/String;I)V

    return-void
.end method

.method public static setWifiConnectType(I)V
    .locals 2

    .line 291
    sget-object v0, Lcom/igrs/common/PreferenceUtils;->INSTANCE:Lcom/igrs/common/PreferenceUtils;

    const-string v1, "wifi_connect_type"

    invoke-virtual {v0, v1, p0}, Lcom/igrs/common/PreferenceUtils;->applyInt(Ljava/lang/String;I)V

    return-void
.end method

.method public static set_moon(Z)V
    .locals 2

    .line 350
    sget-object v0, Lcom/igrs/common/PreferenceUtils;->INSTANCE:Lcom/igrs/common/PreferenceUtils;

    const-string v1, "moon"

    invoke-virtual {v0, v1, p0}, Lcom/igrs/common/PreferenceUtils;->applyBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public static wifiConnectType()I
    .locals 3

    .line 287
    sget-object v0, Lcom/igrs/common/PreferenceUtils;->INSTANCE:Lcom/igrs/common/PreferenceUtils;

    const-string v1, "wifi_connect_type"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/igrs/common/PreferenceUtils;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method
