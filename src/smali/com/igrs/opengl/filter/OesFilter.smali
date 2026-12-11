.class public Lcom/igrs/opengl/filter/OesFilter;
.super Lcom/igrs/opengl/filter/AFilter;
.source "OesFilter.java"


# instance fields
.field fragmentShaderSource:Ljava/lang/String;

.field private mCoordMatrix:[F

.field private mHCoordMatrix:I

.field vertexShaderSource:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 47
    invoke-direct {p0}, Lcom/igrs/opengl/filter/AFilter;-><init>()V

    .line 21
    sget-object v0, Lcom/igrs/opengl/filter/OesFilter;->OM:[F

    const/16 v1, 0x10

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v0

    iput-object v0, p0, Lcom/igrs/opengl/filter/OesFilter;->mCoordMatrix:[F

    const-string v0, "attribute vec4 vPosition;\nattribute vec2 vCoord;\nuniform mat4 vMatrix;\nuniform mat4 vCoordMatrix;\nvarying vec2 textureCoordinate;\n\nvoid main(){\n    gl_Position = vMatrix*vPosition;\n    textureCoordinate = (vCoordMatrix*vec4(vCoord,0,1)).xy;\n}"

    .line 24
    iput-object v0, p0, Lcom/igrs/opengl/filter/OesFilter;->vertexShaderSource:Ljava/lang/String;

    const-string v0, "#extension GL_OES_EGL_image_external : require\nprecision mediump float;\nvarying vec2 textureCoordinate;\nuniform samplerExternalOES vTexture;\nvoid main() {\n    gl_FragColor = texture2D( vTexture, textureCoordinate );\n}"

    .line 36
    iput-object v0, p0, Lcom/igrs/opengl/filter/OesFilter;->fragmentShaderSource:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected onBindTexture()V
    .locals 2

    const v0, 0x84c0

    .line 68
    invoke-static {v0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    const v0, 0x8d65

    .line 69
    invoke-virtual {p0}, Lcom/igrs/opengl/filter/OesFilter;->getTextureId()I

    move-result v1

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 70
    iget v0, p0, Lcom/igrs/opengl/filter/OesFilter;->mHTexture:I

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glUniform1i(II)V

    return-void
.end method

.method protected onCreate()V
    .locals 2

    .line 53
    iget-object v0, p0, Lcom/igrs/opengl/filter/OesFilter;->vertexShaderSource:Ljava/lang/String;

    iget-object v1, p0, Lcom/igrs/opengl/filter/OesFilter;->fragmentShaderSource:Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Lcom/igrs/opengl/filter/OesFilter;->createProgram(Ljava/lang/String;Ljava/lang/String;)V

    .line 54
    iget v0, p0, Lcom/igrs/opengl/filter/OesFilter;->mProgram:I

    const-string v1, "vCoordMatrix"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/igrs/opengl/filter/OesFilter;->mHCoordMatrix:I

    return-void
.end method

.method protected onSetExpandData()V
    .locals 4

    .line 63
    invoke-super {p0}, Lcom/igrs/opengl/filter/AFilter;->onSetExpandData()V

    .line 64
    iget v0, p0, Lcom/igrs/opengl/filter/OesFilter;->mHCoordMatrix:I

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/igrs/opengl/filter/OesFilter;->mCoordMatrix:[F

    const/4 v3, 0x1

    invoke-static {v0, v3, v1, v2, v1}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    return-void
.end method

.method protected onSizeChanged(II)V
    .locals 0

    return-void
.end method

.method public setCoordMatrix([F)V
    .locals 0

    .line 58
    iput-object p1, p0, Lcom/igrs/opengl/filter/OesFilter;->mCoordMatrix:[F

    return-void
.end method
