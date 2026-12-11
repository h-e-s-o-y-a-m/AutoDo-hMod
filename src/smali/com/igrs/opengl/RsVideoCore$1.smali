.class Lcom/igrs/opengl/RsVideoCore$1;
.super Ljava/lang/Object;
.source "RsVideoCore.java"

# interfaces
.implements Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/opengl/RsVideoCore;->setThreadOwner(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private count_false:I

.field private count_true:I

.field private fps_count:I

.field final synthetic this$0:Lcom/igrs/opengl/RsVideoCore;


# direct methods
.method constructor <init>(Lcom/igrs/opengl/RsVideoCore;)V
    .locals 0

    .line 149
    iput-object p1, p0, Lcom/igrs/opengl/RsVideoCore$1;->this$0:Lcom/igrs/opengl/RsVideoCore;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 150
    iput p1, p0, Lcom/igrs/opengl/RsVideoCore$1;->count_true:I

    .line 151
    iput p1, p0, Lcom/igrs/opengl/RsVideoCore$1;->count_false:I

    .line 152
    iput p1, p0, Lcom/igrs/opengl/RsVideoCore$1;->fps_count:I

    return-void
.end method


# virtual methods
.method public onFrameAvailable(Landroid/graphics/SurfaceTexture;)V
    .locals 3

    .line 157
    :try_start_0
    iget v0, p0, Lcom/igrs/opengl/RsVideoCore$1;->fps_count:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/igrs/opengl/RsVideoCore$1;->fps_count:I

    .line 158
    iget-object v0, p0, Lcom/igrs/opengl/RsVideoCore$1;->this$0:Lcom/igrs/opengl/RsVideoCore;

    invoke-static {v0}, Lcom/igrs/opengl/RsVideoCore;->access$000(Lcom/igrs/opengl/RsVideoCore;)Landroid/graphics/SurfaceTexture;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->updateTexImage()V

    .line 159
    iget-object v0, p0, Lcom/igrs/opengl/RsVideoCore$1;->this$0:Lcom/igrs/opengl/RsVideoCore;

    invoke-virtual {p1}, Landroid/graphics/SurfaceTexture;->getTimestamp()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/igrs/opengl/RsVideoCore;->access$100(Lcom/igrs/opengl/RsVideoCore;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 161
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method
