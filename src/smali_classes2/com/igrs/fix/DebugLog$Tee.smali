.class final Lcom/igrs/fix/DebugLog$Tee;
.super Ljava/io/OutputStream;
.source "DebugLog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/fix/DebugLog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Tee"
.end annotation


# instance fields
.field final buf:Ljava/io/ByteArrayOutputStream;

.field final name:Ljava/lang/String;

.field final orig:Ljava/io/OutputStream;


# direct methods
.method constructor <init>(Ljava/io/OutputStream;Ljava/lang/String;)V
    .locals 1

    .line 234
    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    .line 232
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    iput-object v0, p0, Lcom/igrs/fix/DebugLog$Tee;->buf:Ljava/io/ByteArrayOutputStream;

    .line 234
    iput-object p1, p0, Lcom/igrs/fix/DebugLog$Tee;->orig:Ljava/io/OutputStream;

    iput-object p2, p0, Lcom/igrs/fix/DebugLog$Tee;->name:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public flush()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 246
    iget-object v0, p0, Lcom/igrs/fix/DebugLog$Tee;->orig:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    return-void
.end method

.method public declared-synchronized write(I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 237
    :try_start_0
    iget-object v0, p0, Lcom/igrs/fix/DebugLog$Tee;->orig:Ljava/io/OutputStream;

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write(I)V

    .line 238
    const/16 v0, 0xa

    if-ne p1, v0, :cond_1

    .line 239
    invoke-static {}, Lcom/igrs/fix/DebugLog;->access$600()Z

    move-result p1

    if-eqz p1, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/igrs/fix/DebugLog$Tee;->name:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ": "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/igrs/fix/DebugLog$Tee;->buf:Ljava/io/ByteArrayOutputStream;

    const-string v1, "UTF-8"

    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/fix/LogSanitizer;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/fix/DebugLog;->access$200(Ljava/lang/String;)V

    .line 240
    :cond_0
    iget-object p1, p0, Lcom/igrs/fix/DebugLog$Tee;->buf:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->reset()V

    goto :goto_0

    .line 241
    :cond_1
    iget-object v0, p0, Lcom/igrs/fix/DebugLog$Tee;->buf:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v0

    const/16 v1, 0x2000

    if-ge v0, v1, :cond_2

    .line 242
    iget-object v0, p0, Lcom/igrs/fix/DebugLog$Tee;->buf:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0, p1}, Ljava/io/ByteArrayOutputStream;->write(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 244
    :cond_2
    :goto_0
    monitor-exit p0

    return-void

    .line 236
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
