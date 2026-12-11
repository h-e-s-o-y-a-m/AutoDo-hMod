.class public Lcom/igrs/opengl/filter/NoFilter;
.super Lcom/igrs/opengl/filter/AFilter;
.source "NoFilter.java"


# instance fields
.field private coord:[F

.field fragmentShaderSource:Ljava/lang/String;

.field vertexShaderSource:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 40
    invoke-direct {p0}, Lcom/igrs/opengl/filter/AFilter;-><init>()V

    const-string v0, "attribute vec4 vPosition;\nattribute vec2 vCoord;\nuniform mat4 vMatrix;\n\nvarying vec2 textureCoordinate;\n\nvoid main(){\n    gl_Position = vMatrix*vPosition;\n    textureCoordinate = vCoord;\n}"

    .line 19
    iput-object v0, p0, Lcom/igrs/opengl/filter/NoFilter;->vertexShaderSource:Ljava/lang/String;

    const-string v0, "precision mediump float;\nvarying vec2 textureCoordinate;\nuniform sampler2D vTexture;\nvoid main() {\n    gl_FragColor = texture2D( vTexture, textureCoordinate );\n}"

    .line 31
    iput-object v0, p0, Lcom/igrs/opengl/filter/NoFilter;->fragmentShaderSource:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected onCreate()V
    .locals 2

    .line 45
    iget-object v0, p0, Lcom/igrs/opengl/filter/NoFilter;->vertexShaderSource:Ljava/lang/String;

    iget-object v1, p0, Lcom/igrs/opengl/filter/NoFilter;->fragmentShaderSource:Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Lcom/igrs/opengl/filter/NoFilter;->createProgram(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected onSizeChanged(II)V
    .locals 0

    return-void
.end method

.method public setLocalViewMirror(Z)V
    .locals 2

    .line 55
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "NoFilter-----setLocalViewMirror:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    const/16 v0, 0x8

    if-eqz p1, :cond_0

    new-array p1, v0, [F

    .line 57
    fill-array-data p1, :array_0

    iput-object p1, p0, Lcom/igrs/opengl/filter/NoFilter;->coord:[F

    goto :goto_0

    :cond_0
    new-array p1, v0, [F

    .line 64
    fill-array-data p1, :array_1

    iput-object p1, p0, Lcom/igrs/opengl/filter/NoFilter;->coord:[F

    .line 71
    :goto_0
    iget-object p1, p0, Lcom/igrs/opengl/filter/NoFilter;->mTexBuffer:Ljava/nio/FloatBuffer;

    invoke-virtual {p1}, Ljava/nio/FloatBuffer;->clear()Ljava/nio/Buffer;

    .line 72
    iget-object p1, p0, Lcom/igrs/opengl/filter/NoFilter;->mTexBuffer:Ljava/nio/FloatBuffer;

    iget-object v0, p0, Lcom/igrs/opengl/filter/NoFilter;->coord:[F

    invoke-virtual {p1, v0}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    .line 73
    iget-object p1, p0, Lcom/igrs/opengl/filter/NoFilter;->mTexBuffer:Ljava/nio/FloatBuffer;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    return-void

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data
.end method
