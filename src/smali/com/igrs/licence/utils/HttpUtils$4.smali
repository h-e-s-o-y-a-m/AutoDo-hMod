.class Lcom/igrs/licence/utils/HttpUtils$4;
.super Ljava/lang/Object;
.source "HttpUtils.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/licence/utils/HttpUtils;->onError(Lcom/igrs/licence/utils/HttpUtils$HttpCallback;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/licence/utils/HttpUtils;

.field final synthetic val$callback:Lcom/igrs/licence/utils/HttpUtils$HttpCallback;

.field final synthetic val$msg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/igrs/licence/utils/HttpUtils;Lcom/igrs/licence/utils/HttpUtils$HttpCallback;Ljava/lang/String;)V
    .locals 0

    .line 200
    iput-object p1, p0, Lcom/igrs/licence/utils/HttpUtils$4;->this$0:Lcom/igrs/licence/utils/HttpUtils;

    iput-object p2, p0, Lcom/igrs/licence/utils/HttpUtils$4;->val$callback:Lcom/igrs/licence/utils/HttpUtils$HttpCallback;

    iput-object p3, p0, Lcom/igrs/licence/utils/HttpUtils$4;->val$msg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 203
    iget-object v0, p0, Lcom/igrs/licence/utils/HttpUtils$4;->val$callback:Lcom/igrs/licence/utils/HttpUtils$HttpCallback;

    iget-object v1, p0, Lcom/igrs/licence/utils/HttpUtils$4;->val$msg:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/igrs/licence/utils/HttpUtils$HttpCallback;->onError(Ljava/lang/String;)V

    return-void
.end method
