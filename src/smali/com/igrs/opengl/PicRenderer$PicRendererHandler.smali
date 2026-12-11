.class Lcom/igrs/opengl/PicRenderer$PicRendererHandler;
.super Landroid/os/Handler;
.source "PicRenderer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/opengl/PicRenderer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PicRendererHandler"
.end annotation


# instance fields
.field private final mWeakPicRenderer:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/igrs/opengl/PicRenderer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/igrs/opengl/PicRenderer;)V
    .locals 1

    .line 148
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    .line 149
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/igrs/opengl/PicRenderer$PicRendererHandler;->mWeakPicRenderer:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 4

    .line 154
    iget v0, p1, Landroid/os/Message;->what:I

    .line 155
    iget-object v1, p0, Lcom/igrs/opengl/PicRenderer$PicRendererHandler;->mWeakPicRenderer:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/igrs/opengl/PicRenderer;

    if-nez v1, :cond_0

    const-string p1, "PicRenderer.handleMessage: PicRenderer is null"

    .line 158
    invoke-static {p1}, Lcom/igrs/common/L;->w(Ljava/lang/String;)V

    return-void

    :cond_0
    if-eqz v0, :cond_6

    const/4 v2, 0x1

    if-eq v0, v2, :cond_5

    const/4 v2, 0x2

    if-eq v0, v2, :cond_4

    const/4 v2, 0x3

    if-eq v0, v2, :cond_3

    const/4 v2, 0x4

    if-eq v0, v2, :cond_2

    const/4 p1, 0x5

    if-ne v0, p1, :cond_1

    .line 178
    invoke-static {v1}, Lcom/igrs/opengl/PicRenderer;->access$500(Lcom/igrs/opengl/PicRenderer;)V

    goto :goto_0

    .line 181
    :cond_1
    new-instance p1, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "PicRenderer Unhandled msg what="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 175
    :cond_2
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/opengl/EGLContext;

    invoke-static {v1, p1}, Lcom/igrs/opengl/PicRenderer;->access$400(Lcom/igrs/opengl/PicRenderer;Landroid/opengl/EGLContext;)V

    goto :goto_0

    .line 172
    :cond_3
    iget v0, p1, Landroid/os/Message;->arg1:I

    iget p1, p1, Landroid/os/Message;->arg2:I

    invoke-static {v1, v0, p1}, Lcom/igrs/opengl/PicRenderer;->access$300(Lcom/igrs/opengl/PicRenderer;II)V

    goto :goto_0

    .line 169
    :cond_4
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-static {v1, v2, v3}, Lcom/igrs/opengl/PicRenderer;->access$200(Lcom/igrs/opengl/PicRenderer;J)V

    goto :goto_0

    .line 166
    :cond_5
    invoke-static {v1}, Lcom/igrs/opengl/PicRenderer;->access$100(Lcom/igrs/opengl/PicRenderer;)V

    goto :goto_0

    .line 163
    :cond_6
    invoke-static {v1}, Lcom/igrs/opengl/PicRenderer;->access$000(Lcom/igrs/opengl/PicRenderer;)V

    :goto_0
    return-void
.end method
