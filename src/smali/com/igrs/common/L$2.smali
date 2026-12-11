.class Lcom/igrs/common/L$2;
.super Ljava/lang/Object;
.source "L.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/common/L;->logToFile()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cacheList:Ljava/util/List;


# direct methods
.method constructor <init>(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 274
    iput-object p1, p0, Lcom/igrs/common/L$2;->val$cacheList:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 280
    :try_start_0
    new-instance v2, Ljava/io/File;

    invoke-static {}, Lcom/igrs/common/L;->access$100()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 281
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_0

    .line 282
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 284
    :cond_0
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "MMdd_HH"

    invoke-direct {v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 285
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v4, Ljava/util/Date;

    invoke-direct {v4}, Ljava/util/Date;-><init>()V

    invoke-virtual {v2, v4}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".log"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 286
    new-instance v3, Ljava/io/File;

    invoke-static {}, Lcom/igrs/common/L;->access$100()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 287
    new-instance v2, Ljava/io/FileWriter;

    const/4 v4, 0x1

    invoke-direct {v2, v3, v4}, Ljava/io/FileWriter;-><init>(Ljava/io/File;Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 288
    :try_start_1
    new-instance v3, Ljava/io/BufferedWriter;

    invoke-direct {v3, v2}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_4
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 289
    :try_start_2
    iget-object v1, p0, Lcom/igrs/common/L$2;->val$cacheList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 290
    invoke-virtual {v3, v4}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 291
    invoke-virtual {v3}, Ljava/io/BufferedWriter;->newLine()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    .line 298
    :cond_1
    :try_start_3
    invoke-virtual {v3}, Ljava/io/BufferedWriter;->flush()V

    .line 299
    invoke-virtual {v3}, Ljava/io/BufferedWriter;->close()V

    .line 303
    invoke-virtual {v2}, Ljava/io/FileWriter;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 309
    :cond_2
    :goto_1
    invoke-static {v0}, Lcom/igrs/common/L;->access$202(Z)Z

    goto/16 :goto_c

    :catchall_0
    move-exception v1

    goto :goto_2

    :catch_0
    move-exception v1

    .line 307
    :try_start_4
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_1

    .line 309
    :goto_2
    invoke-static {v0}, Lcom/igrs/common/L;->access$202(Z)Z

    .line 310
    throw v1

    :catchall_1
    move-exception v1

    move-object v5, v3

    move-object v3, v1

    move-object v1, v5

    goto :goto_3

    :catch_1
    move-object v1, v3

    goto :goto_8

    :catchall_2
    move-exception v3

    goto :goto_3

    :catchall_3
    move-exception v2

    move-object v3, v2

    move-object v2, v1

    :goto_3
    if-eqz v1, :cond_3

    .line 298
    :try_start_5
    invoke-virtual {v1}, Ljava/io/BufferedWriter;->flush()V

    .line 299
    invoke-virtual {v1}, Ljava/io/BufferedWriter;->close()V

    goto :goto_4

    :catchall_4
    move-exception v1

    goto :goto_6

    :catch_2
    move-exception v1

    goto :goto_5

    :cond_3
    :goto_4
    if-eqz v2, :cond_4

    .line 303
    invoke-virtual {v2}, Ljava/io/FileWriter;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    goto :goto_7

    .line 307
    :goto_5
    :try_start_6
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    goto :goto_7

    .line 309
    :goto_6
    invoke-static {v0}, Lcom/igrs/common/L;->access$202(Z)Z

    .line 310
    throw v1

    .line 309
    :cond_4
    :goto_7
    invoke-static {v0}, Lcom/igrs/common/L;->access$202(Z)Z

    .line 311
    throw v3

    :catch_3
    move-object v2, v1

    :catch_4
    :goto_8
    if-eqz v1, :cond_5

    .line 298
    :try_start_7
    invoke-virtual {v1}, Ljava/io/BufferedWriter;->flush()V

    .line 299
    invoke-virtual {v1}, Ljava/io/BufferedWriter;->close()V

    goto :goto_9

    :catchall_5
    move-exception v1

    goto :goto_b

    :catch_5
    move-exception v1

    goto :goto_a

    :cond_5
    :goto_9
    if-eqz v2, :cond_2

    .line 303
    invoke-virtual {v2}, Ljava/io/FileWriter;->close()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_5
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    goto :goto_1

    .line 307
    :goto_a
    :try_start_8
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    goto :goto_1

    .line 309
    :goto_b
    invoke-static {v0}, Lcom/igrs/common/L;->access$202(Z)Z

    .line 310
    throw v1

    :goto_c
    return-void
.end method
