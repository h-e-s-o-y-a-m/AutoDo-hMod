.class Lcom/igrs/audio/filedemo/DecodeOpusPresenter$1;
.super Ljava/lang/Object;
.source "DecodeOpusPresenter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/audio/filedemo/DecodeOpusPresenter;->decodeOpusFile(Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/audio/filedemo/DecodeOpusPresenter;


# direct methods
.method constructor <init>(Lcom/igrs/audio/filedemo/DecodeOpusPresenter;)V
    .locals 0

    .line 31
    iput-object p1, p0, Lcom/igrs/audio/filedemo/DecodeOpusPresenter$1;->this$0:Lcom/igrs/audio/filedemo/DecodeOpusPresenter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 34
    iget-object v0, p0, Lcom/igrs/audio/filedemo/DecodeOpusPresenter$1;->this$0:Lcom/igrs/audio/filedemo/DecodeOpusPresenter;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/igrs/audio/filedemo/DecodeOpusPresenter;->access$000(Lcom/igrs/audio/filedemo/DecodeOpusPresenter;Z)V

    return-void
.end method
