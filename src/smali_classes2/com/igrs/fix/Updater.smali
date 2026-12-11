.class public final Lcom/igrs/fix/Updater;
.super Ljava/lang/Object;
.source "Updater.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/igrs/fix/Updater$Fetch;,
        Lcom/igrs/fix/Updater$OpenOnClick;,
        Lcom/igrs/fix/Updater$Deliver;
    }
.end annotation


# static fields
.field static final API_LATEST:Ljava/lang/String; = "https://api.github.com/repos/h-e-s-o-y-a-m/AutoDo-hMod/releases/latest"

.field private static final DAY_MS:J = 0x5265c00L

.field static final RELEASES_PAGE:Ljava/lang/String; = "https://github.com/h-e-s-o-y-a-m/AutoDo-hMod/releases"

.field static final REPO:Ljava/lang/String; = "h-e-s-o-y-a-m/AutoDo-hMod"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static autoCheck(Landroid/app/Activity;)V
    .locals 8

    .line 42
    const-string v0, "update_checked"

    :try_start_0
    const-string v1, "hmod"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 43
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 44
    const-wide/16 v4, 0x0

    invoke-interface {v1, v0, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v4

    sub-long v4, v2, v4

    const-wide/32 v6, 0x5265c00

    cmp-long v4, v4, v6

    if-gez v4, :cond_0

    return-void

    .line 45
    :cond_0
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 46
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/igrs/fix/Updater$Fetch;

    const/4 v2, 0x1

    invoke-direct {v1, p0, v2}, Lcom/igrs/fix/Updater$Fetch;-><init>(Landroid/app/Activity;Z)V

    const-string p0, "hmod-update"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 48
    goto :goto_0

    .line 47
    :catchall_0
    move-exception p0

    .line 49
    :goto_0
    return-void
.end method

.method public static check(Landroid/app/Activity;)V
    .locals 3

    .line 33
    invoke-static {}, Lcom/igrs/fix/Updater;->ru()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "\u041f\u0440\u043e\u0432\u0435\u0440\u044f\u044e \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f\u2026"

    goto :goto_0

    :cond_0
    const-string v0, "Checking for updates\u2026"

    :goto_0
    invoke-static {p0, v0}, Lcom/igrs/fix/Updater;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    .line 34
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/igrs/fix/Updater$Fetch;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/igrs/fix/Updater$Fetch;-><init>(Landroid/app/Activity;Z)V

    const-string p0, "hmod-update"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 35
    return-void
.end method

.method static compare(Ljava/lang/String;Ljava/lang/String;)I
    .locals 4

    .line 138
    invoke-static {p0}, Lcom/igrs/fix/Updater;->strip(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "[^0-9]+"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    invoke-static {p1}, Lcom/igrs/fix/Updater;->strip(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 139
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    array-length v2, p0

    array-length v3, p1

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 140
    array-length v2, p0

    if-ge v1, v2, :cond_0

    aget-object v2, p0, v1

    invoke-static {v2}, Lcom/igrs/fix/Updater;->num(Ljava/lang/String;)I

    move-result v2

    goto :goto_1

    :cond_0
    move v2, v0

    :goto_1
    array-length v3, p1

    if-ge v1, v3, :cond_1

    aget-object v3, p1, v1

    invoke-static {v3}, Lcom/igrs/fix/Updater;->num(Ljava/lang/String;)I

    move-result v3

    goto :goto_2

    :cond_1
    move v3, v0

    .line 141
    :goto_2
    if-eq v2, v3, :cond_3

    if-ge v2, v3, :cond_2

    const/4 p0, -0x1

    goto :goto_3

    :cond_2
    const/4 p0, 0x1

    :goto_3
    return p0

    .line 139
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 143
    :cond_4
    return v0
.end method

.method public static currentVersion(Landroid/app/Activity;)Ljava/lang/String;
    .locals 2

    .line 125
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    iget-object p0, p0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 126
    :catchall_0
    move-exception p0

    .line 127
    const-string p0, "0"

    return-object p0
.end method

.method static num(Ljava/lang/String;)I
    .locals 2

    .line 147
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return v0

    :catch_0
    move-exception p0

    return v0
.end method

.method static onResult(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 2

    .line 102
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_c

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_6

    .line 103
    :cond_0
    if-nez p1, :cond_2

    .line 104
    if-nez p4, :cond_1

    const-string p1, "https://github.com/h-e-s-o-y-a-m/AutoDo-hMod/releases"

    invoke-static {p0, p1}, Lcom/igrs/fix/Updater;->open(Landroid/app/Activity;Ljava/lang/String;)V

    .line 105
    :cond_1
    return-void

    .line 107
    :cond_2
    invoke-static {p0}, Lcom/igrs/fix/Updater;->currentVersion(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v0

    .line 108
    invoke-static {p1, v0}, Lcom/igrs/fix/Updater;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-gtz v1, :cond_5

    .line 109
    if-nez p4, :cond_4

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/igrs/fix/Updater;->ru()Z

    move-result p2

    if-eqz p2, :cond_3

    const-string p2, "\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u0430 \u043f\u043e\u0441\u043b\u0435\u0434\u043d\u044f\u044f \u0432\u0435\u0440\u0441\u0438\u044f "

    goto :goto_0

    :cond_3
    const-string p2, "You have the latest version "

    :goto_0
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/igrs/fix/Updater;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    .line 110
    :cond_4
    return-void

    .line 112
    :cond_5
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/igrs/fix/Updater;->ru()Z

    move-result v1

    if-eqz v1, :cond_6

    const-string v1, "\u0421\u0435\u0439\u0447\u0430\u0441 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u0430 "

    goto :goto_1

    :cond_6
    const-string v1, "Installed: "

    :goto_1
    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    .line 113
    invoke-static {}, Lcom/igrs/fix/Updater;->ru()Z

    move-result v0

    if-eqz v0, :cond_7

    const-string v0, ", \u0434\u043e\u0441\u0442\u0443\u043f\u043d\u0430 "

    goto :goto_2

    :cond_7
    const-string v0, ", available: "

    :goto_2
    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-static {p1}, Lcom/igrs/fix/Updater;->strip(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 114
    if-eqz p3, :cond_8

    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/String;->isEmpty()Z

    move-result p4

    if-nez p4, :cond_8

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p4, "\n\n"

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 115
    :cond_8
    new-instance p3, Landroid/app/AlertDialog$Builder;

    invoke-direct {p3, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 116
    invoke-static {}, Lcom/igrs/fix/Updater;->ru()Z

    move-result p4

    if-eqz p4, :cond_9

    const-string p4, "\u0414\u043e\u0441\u0442\u0443\u043f\u043d\u043e \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u0435"

    goto :goto_3

    :cond_9
    const-string p4, "Update available"

    :goto_3
    invoke-virtual {p3, p4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p3

    .line 117
    invoke-virtual {p3, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 118
    invoke-static {}, Lcom/igrs/fix/Updater;->ru()Z

    move-result p3

    if-eqz p3, :cond_a

    const-string p3, "\u0421\u043a\u0430\u0447\u0430\u0442\u044c"

    goto :goto_4

    :cond_a
    const-string p3, "Download"

    :goto_4
    new-instance p4, Lcom/igrs/fix/Updater$OpenOnClick;

    invoke-direct {p4, p0, p2}, Lcom/igrs/fix/Updater$OpenOnClick;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    invoke-virtual {p1, p3, p4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 119
    invoke-static {}, Lcom/igrs/fix/Updater;->ru()Z

    move-result p1

    if-eqz p1, :cond_b

    const-string p1, "\u041f\u043e\u0437\u0436\u0435"

    goto :goto_5

    :cond_b
    const-string p1, "Later"

    :goto_5
    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 120
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 121
    return-void

    .line 102
    :cond_c
    :goto_6
    return-void
.end method

.method static open(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 3

    .line 152
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 155
    goto :goto_0

    .line 153
    :catchall_0
    move-exception v0

    .line 154
    invoke-static {p0, p1}, Lcom/igrs/fix/Updater;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    .line 156
    :goto_0
    return-void
.end method

.method static read(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 167
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 168
    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 170
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 171
    :cond_0
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 172
    const-string p0, "UTF-8"

    invoke-virtual {v0, p0}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static ru()Z
    .locals 2

    .line 163
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ru"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method static strip(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 132
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 133
    const-string v0, "v"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "V"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_1
    return-object p0
.end method

.method static toast(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 1

    .line 159
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 160
    return-void
.end method
