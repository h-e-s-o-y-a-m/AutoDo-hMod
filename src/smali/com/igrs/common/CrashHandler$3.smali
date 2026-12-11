.class Lcom/igrs/common/CrashHandler$3;
.super Ljava/lang/Object;
.source "CrashHandler.java"

# interfaces
.implements Ljava/io/FilenameFilter;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/common/CrashHandler;->autoClear(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/common/CrashHandler;

.field final synthetic val$autoClearDay:I


# direct methods
.method constructor <init>(Lcom/igrs/common/CrashHandler;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 261
    iput-object p1, p0, Lcom/igrs/common/CrashHandler$3;->this$0:Lcom/igrs/common/CrashHandler;

    iput p2, p0, Lcom/igrs/common/CrashHandler$3;->val$autoClearDay:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(Ljava/io/File;Ljava/lang/String;)Z
    .locals 2

    .line 265
    invoke-static {p2}, Lcom/igrs/common/FileUtils;->getFileNameWithoutExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 266
    iget p2, p0, Lcom/igrs/common/CrashHandler$3;->val$autoClearDay:I

    if-gez p2, :cond_0

    goto :goto_0

    :cond_0
    mul-int/lit8 p2, p2, -0x1

    .line 267
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "crash-"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p2}, Lcom/igrs/common/DateUtil;->getOtherDay(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 268
    invoke-virtual {p2, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    if-ltz p1, :cond_1

    const/4 p1, 0x1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_1
    return p1
.end method
