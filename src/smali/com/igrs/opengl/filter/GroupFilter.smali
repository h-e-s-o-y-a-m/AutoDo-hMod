.class public Lcom/igrs/opengl/filter/GroupFilter;
.super Lcom/igrs/opengl/filter/AFilter;
.source "GroupFilter.java"


# instance fields
.field LOCK_FILTER:Ljava/util/concurrent/locks/Lock;

.field private final fFrame:[I

.field private final fRender:[I

.field private final fTexture:[I

.field private final fTextureSize:I

.field private height:I

.field private final mFilterQueue:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "Lcom/igrs/opengl/filter/AFilter;",
            ">;"
        }
    .end annotation
.end field

.field private final mFilters:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/igrs/opengl/filter/AFilter;",
            ">;"
        }
    .end annotation
.end field

.field private size:I

.field private textureIndex:I

.field private width:I


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 30
    invoke-direct {p0}, Lcom/igrs/opengl/filter/AFilter;-><init>()V

    const/4 v0, 0x0

    .line 26
    iput v0, p0, Lcom/igrs/opengl/filter/GroupFilter;->width:I

    iput v0, p0, Lcom/igrs/opengl/filter/GroupFilter;->height:I

    .line 27
    iput v0, p0, Lcom/igrs/opengl/filter/GroupFilter;->size:I

    .line 39
    new-instance v1, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v1}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v1, p0, Lcom/igrs/opengl/filter/GroupFilter;->LOCK_FILTER:Ljava/util/concurrent/locks/Lock;

    const/4 v1, 0x2

    .line 133
    iput v1, p0, Lcom/igrs/opengl/filter/GroupFilter;->fTextureSize:I

    const/4 v2, 0x1

    new-array v3, v2, [I

    .line 134
    iput-object v3, p0, Lcom/igrs/opengl/filter/GroupFilter;->fFrame:[I

    new-array v2, v2, [I

    .line 135
    iput-object v2, p0, Lcom/igrs/opengl/filter/GroupFilter;->fRender:[I

    new-array v1, v1, [I

    .line 136
    iput-object v1, p0, Lcom/igrs/opengl/filter/GroupFilter;->fTexture:[I

    .line 137
    iput v0, p0, Lcom/igrs/opengl/filter/GroupFilter;->textureIndex:I

    .line 31
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/igrs/opengl/filter/GroupFilter;->mFilters:Ljava/util/List;

    .line 32
    new-instance v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    iput-object v0, p0, Lcom/igrs/opengl/filter/GroupFilter;->mFilterQueue:Ljava/util/Queue;

    return-void
.end method

.method private createFrameBuffer()Z
    .locals 6

    .line 141
    iget-object v0, p0, Lcom/igrs/opengl/filter/GroupFilter;->fFrame:[I

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glGenFramebuffers(I[II)V

    .line 142
    iget-object v0, p0, Lcom/igrs/opengl/filter/GroupFilter;->fRender:[I

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glGenRenderbuffers(I[II)V

    .line 144
    invoke-direct {p0}, Lcom/igrs/opengl/filter/GroupFilter;->genTextures()V

    .line 145
    iget-object v0, p0, Lcom/igrs/opengl/filter/GroupFilter;->fFrame:[I

    aget v0, v0, v2

    const v1, 0x8d40

    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 146
    iget-object v0, p0, Lcom/igrs/opengl/filter/GroupFilter;->fRender:[I

    aget v0, v0, v2

    const v3, 0x8d41

    invoke-static {v3, v0}, Landroid/opengl/GLES20;->glBindRenderbuffer(II)V

    .line 147
    iget v0, p0, Lcom/igrs/opengl/filter/GroupFilter;->width:I

    iget v4, p0, Lcom/igrs/opengl/filter/GroupFilter;->height:I

    const v5, 0x81a5

    invoke-static {v3, v5, v0, v4}, Landroid/opengl/GLES20;->glRenderbufferStorage(IIII)V

    .line 148
    iget-object v0, p0, Lcom/igrs/opengl/filter/GroupFilter;->fTexture:[I

    aget v0, v0, v2

    const v4, 0x8ce0

    const/16 v5, 0xde1

    invoke-static {v1, v4, v5, v0, v2}, Landroid/opengl/GLES20;->glFramebufferTexture2D(IIIII)V

    .line 149
    iget-object v0, p0, Lcom/igrs/opengl/filter/GroupFilter;->fRender:[I

    aget v0, v0, v2

    const v4, 0x8d00

    invoke-static {v1, v4, v3, v0}, Landroid/opengl/GLES20;->glFramebufferRenderbuffer(IIII)V

    .line 154
    invoke-direct {p0}, Lcom/igrs/opengl/filter/GroupFilter;->unBindFrame()V

    return v2
.end method

.method private deleteFrameBuffer()V
    .locals 3

    .line 179
    iget-object v0, p0, Lcom/igrs/opengl/filter/GroupFilter;->fRender:[I

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glDeleteRenderbuffers(I[II)V

    .line 180
    iget-object v0, p0, Lcom/igrs/opengl/filter/GroupFilter;->fFrame:[I

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glDeleteFramebuffers(I[II)V

    .line 181
    iget-object v0, p0, Lcom/igrs/opengl/filter/GroupFilter;->fTexture:[I

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    return-void
.end method

.method private genTextures()V
    .locals 13

    .line 160
    iget-object v0, p0, Lcom/igrs/opengl/filter/GroupFilter;->fTexture:[I

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    :goto_0
    if-ge v2, v1, :cond_0

    .line 162
    iget-object v0, p0, Lcom/igrs/opengl/filter/GroupFilter;->fTexture:[I

    aget v0, v0, v2

    const/16 v3, 0xde1

    invoke-static {v3, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    const/16 v4, 0xde1

    const/4 v5, 0x0

    const/16 v6, 0x1908

    .line 163
    iget v7, p0, Lcom/igrs/opengl/filter/GroupFilter;->width:I

    iget v8, p0, Lcom/igrs/opengl/filter/GroupFilter;->height:I

    const/4 v9, 0x0

    const/16 v10, 0x1908

    const/16 v11, 0x1401

    const/4 v12, 0x0

    invoke-static/range {v4 .. v12}, Landroid/opengl/GLES20;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    const/16 v0, 0x2802

    const v4, 0x812f

    .line 164
    invoke-static {v3, v0, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    const/16 v0, 0x2803

    .line 165
    invoke-static {v3, v0, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    const/16 v0, 0x2800

    const/16 v4, 0x2601

    .line 166
    invoke-static {v3, v0, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    const/16 v0, 0x2801

    .line 167
    invoke-static {v3, v0, v4}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private unBindFrame()V
    .locals 2

    const v0, 0x8d41

    const/4 v1, 0x0

    .line 173
    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glBindRenderbuffer(II)V

    const v0, 0x8d40

    .line 174
    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    return-void
.end method

.method private updateFilter()V
    .locals 3

    .line 103
    iget-object v0, p0, Lcom/igrs/opengl/filter/GroupFilter;->LOCK_FILTER:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 105
    :goto_0
    iget-object v0, p0, Lcom/igrs/opengl/filter/GroupFilter;->mFilterQueue:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/igrs/opengl/filter/AFilter;

    if-eqz v0, :cond_0

    .line 106
    invoke-virtual {v0}, Lcom/igrs/opengl/filter/AFilter;->create()V

    .line 107
    iget v1, p0, Lcom/igrs/opengl/filter/GroupFilter;->width:I

    iget v2, p0, Lcom/igrs/opengl/filter/GroupFilter;->height:I

    invoke-virtual {v0, v1, v2}, Lcom/igrs/opengl/filter/AFilter;->setSize(II)V

    .line 108
    iget-object v1, p0, Lcom/igrs/opengl/filter/GroupFilter;->mFilters:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 109
    iget v0, p0, Lcom/igrs/opengl/filter/GroupFilter;->size:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/igrs/opengl/filter/GroupFilter;->size:I

    goto :goto_0

    .line 111
    :cond_0
    iget-object v0, p0, Lcom/igrs/opengl/filter/GroupFilter;->LOCK_FILTER:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void
.end method


# virtual methods
.method public addFilter(Lcom/igrs/opengl/filter/AFilter;)V
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/igrs/opengl/filter/GroupFilter;->LOCK_FILTER:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 46
    iget-object v0, p0, Lcom/igrs/opengl/filter/GroupFilter;->mFilterQueue:Ljava/util/Queue;

    invoke-interface {v0, p1}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    .line 47
    iget-object p1, p0, Lcom/igrs/opengl/filter/GroupFilter;->LOCK_FILTER:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void
.end method

.method public clearAll()V
    .locals 1

    .line 71
    iget-object v0, p0, Lcom/igrs/opengl/filter/GroupFilter;->LOCK_FILTER:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 72
    iget-object v0, p0, Lcom/igrs/opengl/filter/GroupFilter;->mFilterQueue:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->clear()V

    .line 73
    iget-object v0, p0, Lcom/igrs/opengl/filter/GroupFilter;->mFilters:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    .line 74
    iput v0, p0, Lcom/igrs/opengl/filter/GroupFilter;->size:I

    .line 75
    iget-object v0, p0, Lcom/igrs/opengl/filter/GroupFilter;->LOCK_FILTER:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void
.end method

.method public draw()V
    .locals 7

    .line 79
    invoke-direct {p0}, Lcom/igrs/opengl/filter/GroupFilter;->updateFilter()V

    const/4 v0, 0x0

    .line 80
    iput v0, p0, Lcom/igrs/opengl/filter/GroupFilter;->textureIndex:I

    .line 81
    iget v1, p0, Lcom/igrs/opengl/filter/GroupFilter;->size:I

    if-lez v1, :cond_2

    .line 82
    iget-object v1, p0, Lcom/igrs/opengl/filter/GroupFilter;->LOCK_FILTER:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 83
    iget-object v1, p0, Lcom/igrs/opengl/filter/GroupFilter;->mFilters:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/igrs/opengl/filter/AFilter;

    .line 84
    iget-object v3, p0, Lcom/igrs/opengl/filter/GroupFilter;->fFrame:[I

    aget v3, v3, v0

    const v4, 0x8d40

    invoke-static {v4, v3}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    .line 85
    iget-object v3, p0, Lcom/igrs/opengl/filter/GroupFilter;->fTexture:[I

    iget v5, p0, Lcom/igrs/opengl/filter/GroupFilter;->textureIndex:I

    rem-int/lit8 v5, v5, 0x2

    aget v3, v3, v5

    const v5, 0x8ce0

    const/16 v6, 0xde1

    invoke-static {v4, v5, v6, v3, v0}, Landroid/opengl/GLES20;->glFramebufferTexture2D(IIIII)V

    .line 86
    iget-object v3, p0, Lcom/igrs/opengl/filter/GroupFilter;->fRender:[I

    aget v3, v3, v0

    const v5, 0x8d00

    const v6, 0x8d41

    invoke-static {v4, v5, v6, v3}, Landroid/opengl/GLES20;->glFramebufferRenderbuffer(IIII)V

    .line 87
    iget v3, p0, Lcom/igrs/opengl/filter/GroupFilter;->width:I

    iget v4, p0, Lcom/igrs/opengl/filter/GroupFilter;->height:I

    invoke-static {v0, v0, v3, v4}, Landroid/opengl/GLES20;->glViewport(IIII)V

    .line 88
    iget v3, p0, Lcom/igrs/opengl/filter/GroupFilter;->textureIndex:I

    if-nez v3, :cond_0

    .line 89
    invoke-virtual {p0}, Lcom/igrs/opengl/filter/GroupFilter;->getTextureId()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/igrs/opengl/filter/AFilter;->setTextureId(I)V

    goto :goto_1

    .line 91
    :cond_0
    iget-object v4, p0, Lcom/igrs/opengl/filter/GroupFilter;->fTexture:[I

    add-int/lit8 v3, v3, -0x1

    rem-int/lit8 v3, v3, 0x2

    aget v3, v4, v3

    invoke-virtual {v2, v3}, Lcom/igrs/opengl/filter/AFilter;->setTextureId(I)V

    .line 93
    :goto_1
    invoke-virtual {v2}, Lcom/igrs/opengl/filter/AFilter;->draw()V

    .line 94
    invoke-direct {p0}, Lcom/igrs/opengl/filter/GroupFilter;->unBindFrame()V

    .line 95
    iget v2, p0, Lcom/igrs/opengl/filter/GroupFilter;->textureIndex:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/igrs/opengl/filter/GroupFilter;->textureIndex:I

    goto :goto_0

    .line 97
    :cond_1
    iget-object v0, p0, Lcom/igrs/opengl/filter/GroupFilter;->LOCK_FILTER:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    :cond_2
    return-void
.end method

.method public getOutputTexture()I
    .locals 2

    .line 116
    iget v0, p0, Lcom/igrs/opengl/filter/GroupFilter;->size:I

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/igrs/opengl/filter/GroupFilter;->getTextureId()I

    move-result v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/igrs/opengl/filter/GroupFilter;->fTexture:[I

    iget v1, p0, Lcom/igrs/opengl/filter/GroupFilter;->textureIndex:I

    add-int/lit8 v1, v1, -0x1

    rem-int/lit8 v1, v1, 0x2

    aget v0, v0, v1

    :goto_0
    return v0
.end method

.method protected initBuffer()V
    .locals 0

    return-void
.end method

.method protected onCreate()V
    .locals 0

    return-void
.end method

.method protected onSizeChanged(II)V
    .locals 0

    .line 126
    iput p1, p0, Lcom/igrs/opengl/filter/GroupFilter;->width:I

    .line 127
    iput p2, p0, Lcom/igrs/opengl/filter/GroupFilter;->height:I

    .line 128
    invoke-direct {p0}, Lcom/igrs/opengl/filter/GroupFilter;->updateFilter()V

    .line 129
    invoke-direct {p0}, Lcom/igrs/opengl/filter/GroupFilter;->createFrameBuffer()Z

    return-void
.end method

.method public removeFilter(I)Lcom/igrs/opengl/filter/AFilter;
    .locals 1

    .line 61
    iget-object v0, p0, Lcom/igrs/opengl/filter/GroupFilter;->LOCK_FILTER:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 62
    iget-object v0, p0, Lcom/igrs/opengl/filter/GroupFilter;->mFilters:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/igrs/opengl/filter/AFilter;

    if-eqz p1, :cond_0

    .line 64
    iget v0, p0, Lcom/igrs/opengl/filter/GroupFilter;->size:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/igrs/opengl/filter/GroupFilter;->size:I

    .line 66
    :cond_0
    iget-object v0, p0, Lcom/igrs/opengl/filter/GroupFilter;->LOCK_FILTER:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-object p1
.end method

.method public removeFilter(Lcom/igrs/opengl/filter/AFilter;)Z
    .locals 1

    .line 51
    iget-object v0, p0, Lcom/igrs/opengl/filter/GroupFilter;->LOCK_FILTER:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 52
    iget-object v0, p0, Lcom/igrs/opengl/filter/GroupFilter;->mFilters:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 54
    iget v0, p0, Lcom/igrs/opengl/filter/GroupFilter;->size:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/igrs/opengl/filter/GroupFilter;->size:I

    .line 56
    :cond_0
    iget-object v0, p0, Lcom/igrs/opengl/filter/GroupFilter;->LOCK_FILTER:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return p1
.end method
