.class public Lcom/igrs/opengl/filter/Beauty;
.super Lcom/igrs/opengl/filter/AFilter;
.source "Beauty.java"


# instance fields
.field private aaCoef:F

.field fragment:Ljava/lang/String;

.field private gHHeight:I

.field private gHWidth:I

.field private gHaaCoef:I

.field private gHiternum:I

.field private gHmixCoef:I

.field private iternum:I

.field private mHeight:I

.field private mWidth:I

.field private mixCoef:F

.field vertex:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 146
    invoke-direct {p0}, Lcom/igrs/opengl/filter/AFilter;-><init>()V

    const/16 v0, 0x2d0

    .line 28
    iput v0, p0, Lcom/igrs/opengl/filter/Beauty;->mWidth:I

    const/16 v0, 0x500

    .line 29
    iput v0, p0, Lcom/igrs/opengl/filter/Beauty;->mHeight:I

    const-string v0, "attribute vec4 vPosition;\nattribute vec2 vCoord;\nvarying vec2 textureCoordinate;\nvarying vec2 blurCoord1s[14];\nconst highp float mWidth=720.0;\nconst highp float mHeight=1280.0;\nuniform mat4 vMatrix;\nvoid main( )\n{\n    gl_Position = vMatrix*vPosition;\n    textureCoordinate = vCoord;\n\n    highp float mul_x = 2.0 / mWidth;\n    highp float mul_y = 2.0 / mHeight;\n\n    // 14\u4e2a\u91c7\u6837\u70b9\n    blurCoord1s[0] = vCoord + vec2( 0.0 * mul_x, -10.0 * mul_y );\n    blurCoord1s[1] = vCoord + vec2( 8.0 * mul_x, -5.0 * mul_y );\n    blurCoord1s[2] = vCoord + vec2( 8.0 * mul_x, 5.0 * mul_y );\n    blurCoord1s[3] = vCoord + vec2( 0.0 * mul_x, 10.0 * mul_y );\n    blurCoord1s[4] = vCoord + vec2( -8.0 * mul_x, 5.0 * mul_y );\n    blurCoord1s[5] = vCoord + vec2( -8.0 * mul_x, -5.0 * mul_y );\n    blurCoord1s[6] = vCoord + vec2( 0.0 * mul_x, -6.0 * mul_y );\n    blurCoord1s[7] = vCoord + vec2( -4.0 * mul_x, -4.0 * mul_y );\n    blurCoord1s[8] = vCoord + vec2( -6.0 * mul_x, 0.0 * mul_y );\n    blurCoord1s[9] = vCoord + vec2( -4.0 * mul_x, 4.0 * mul_y );\n    blurCoord1s[10] = vCoord + vec2( 0.0 * mul_x, 6.0 * mul_y );\n    blurCoord1s[11] = vCoord + vec2( 4.0 * mul_x, 4.0 * mul_y );\n    blurCoord1s[12] = vCoord + vec2( 6.0 * mul_x, 0.0 * mul_y );\n    blurCoord1s[13] = vCoord + vec2( 4.0 * mul_x, -4.0 * mul_y );\n}"

    .line 32
    iput-object v0, p0, Lcom/igrs/opengl/filter/Beauty;->vertex:Ljava/lang/String;

    const-string v0, "precision lowp float;\nprecision lowp int;\nuniform sampler2D vTexture;\nuniform int iternum;\nuniform float aaCoef; //\u53c2\u6570\nuniform float mixCoef; //\u6df7\u5408\u7cfb\u6570\nvarying highp vec2 textureCoordinate;\nvarying highp vec2 blurCoord1s[14];\nconst float distanceNormalizationFactor = 4.0;    //\u6807\u51c6\u5316\u8ddd\u79bb\u56e0\u5b50\u5e38\u91cf\nconst mat3 saturateMatrix = mat3(1.1102,-0.0598,-0.061,-0.0774,1.0826,-0.1186,-0.0228,-0.0228,1.1772);\n\nvoid main( ) {\n\n    vec3 centralColor;\n    float central;\n    float gaussianWeightTotal;\n    float sum;\n    float sampleColor;\n    float distanceFromCentralColor;\n    float gaussianWeight;\n\n    //\u901a\u8fc7\u7eff\u8272\u901a\u9053\u6765\u78e8\u76ae\n    //\u53d6\u5f97\u5f53\u524d\u70b9\u989c\u8272\u7684\u7eff\u8272\u901a\u9053\n    central = texture2D( vTexture, textureCoordinate ).g;\n    //\u9ad8\u65af\u6743\u91cd\n    gaussianWeightTotal = 0.2;\n    //\u7eff\u8272\u901a\u9053\u8272\u5f69\u8bb0\u6570\n    sum = central * 0.2;\n\n    // \u8ba1\u7b97\u5404\u4e2a\u91c7\u6837\u70b9\u5904\u7684\u9ad8\u65af\u6743\u91cd\uff0c\u5305\u62ec\u5bc6\u95ed\u6027\u548c\u76f8\u4f3c\u6027\n    for (int i = 0; i < 6; i++) {\n        //\u91c7\u6837\u70b9\u7684\u7eff\u8272\u901a\u9053\n        sampleColor = texture2D( vTexture, blurCoord1s[i] ).g;\n        //\u91c7\u6837\u70b9\u548c\u8ba1\u7b97\u70b9\u7684\u989c\u8272\u5dee\n        distanceFromCentralColor = min( abs( central - sampleColor ) * distanceNormalizationFactor, 1.0 );\n        //\u9ad8\u65af\u6743\u91cd\n        gaussianWeight = 0.05 * (1.0 - distanceFromCentralColor);\n        //\u9ad8\u65af\u6743\u91cd\u603b\u548c\n        gaussianWeightTotal += gaussianWeight;\n        //\u7eff\u8272\u901a\u9053\u8272\u5f69\u8bb0\u6570\u7d2f\u8ba1\n        sum += sampleColor * gaussianWeight;\n    }\n    for (int i = 6; i < 14; i++) {\n        //\u91c7\u6837\u70b9\u7684\u7eff\u8272\u901a\u9053\n        sampleColor = texture2D( vTexture, blurCoord1s[i] ).g;\n        //\u91c7\u6837\u70b9\u548c\u8ba1\u7b97\u70b9\u7684\u989c\u8272\u5dee\n        distanceFromCentralColor = min( abs( central - sampleColor ) * distanceNormalizationFactor, 1.0 );\n        //\u9ad8\u65af\u6743\u91cd\n        gaussianWeight = 0.1 * (1.0 - distanceFromCentralColor);\n        //\u9ad8\u65af\u6743\u91cd\u603b\u548c\n        gaussianWeightTotal += gaussianWeight;\n        //\u7eff\u8272\u901a\u9053\u8272\u5f69\u8bb0\u6570\u7d2f\u8ba1\n        sum += sampleColor * gaussianWeight;\n    }\n\n    //\u91c7\u6837\u540e\u7684\u7eff\u8272\u901a\u9053\u8272\u5f69\u5747\u503c\n    sum = sum / gaussianWeightTotal;\n\n    //\u53d6\u5f97\u5f53\u524d\u70b9\u7684\u989c\u8272\n    centralColor = texture2D( vTexture, textureCoordinate ).rgb;\n    //\u91c7\u6837\u503c\n    sampleColor = centralColor.g - sum + 0.5;\n    //\u8fed\u4ee3\u8ba1\u7b97\n    for (int i = 0; i < iternum; ++i) {\n        if (sampleColor <= 0.5) {\n            sampleColor = sampleColor * sampleColor * 2.0;\n        }else {\n            sampleColor = 1.0 - ((1.0 - sampleColor)*(1.0 - sampleColor) * 2.0);\n        }\n    }\n\n    float aa = 1.0 + pow( centralColor.g, 0.3 )*aaCoef;\n    vec3 smoothColor = centralColor*aa - vec3( sampleColor )*(aa - 1.0);\n    smoothColor = clamp( smoothColor, vec3( 0.0 ), vec3( 1.0 ) );\n    smoothColor = mix( centralColor, smoothColor, pow( centralColor.g, 0.33 ) );\n    smoothColor = mix( centralColor, smoothColor, pow( centralColor.g, mixCoef ) );\n    gl_FragColor = vec4( pow( smoothColor, vec3( 0.96 ) ), 1.0 );\n    vec3 satcolor = gl_FragColor.rgb * saturateMatrix;\n    gl_FragColor.rgb = mix( gl_FragColor.rgb, satcolor, 0.23 );\n\n}"

    .line 63
    iput-object v0, p0, Lcom/igrs/opengl/filter/Beauty;->fragment:Ljava/lang/String;

    return-void
.end method

.method private a(IFF)V
    .locals 0

    .line 188
    iput p1, p0, Lcom/igrs/opengl/filter/Beauty;->iternum:I

    .line 189
    iput p2, p0, Lcom/igrs/opengl/filter/Beauty;->aaCoef:F

    .line 190
    iput p3, p0, Lcom/igrs/opengl/filter/Beauty;->mixCoef:F

    return-void
.end method


# virtual methods
.method protected onCreate()V
    .locals 2

    .line 151
    iget-object v0, p0, Lcom/igrs/opengl/filter/Beauty;->vertex:Ljava/lang/String;

    iget-object v1, p0, Lcom/igrs/opengl/filter/Beauty;->fragment:Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Lcom/igrs/opengl/filter/Beauty;->createProgram(Ljava/lang/String;Ljava/lang/String;)V

    .line 152
    iget v0, p0, Lcom/igrs/opengl/filter/Beauty;->mProgram:I

    const-string v1, "aaCoef"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/igrs/opengl/filter/Beauty;->gHaaCoef:I

    .line 153
    iget v0, p0, Lcom/igrs/opengl/filter/Beauty;->mProgram:I

    const-string v1, "mixCoef"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/igrs/opengl/filter/Beauty;->gHmixCoef:I

    .line 154
    iget v0, p0, Lcom/igrs/opengl/filter/Beauty;->mProgram:I

    const-string v1, "iternum"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/igrs/opengl/filter/Beauty;->gHiternum:I

    .line 155
    iget v0, p0, Lcom/igrs/opengl/filter/Beauty;->mProgram:I

    const-string v1, "mWidth"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/igrs/opengl/filter/Beauty;->gHWidth:I

    .line 156
    iget v0, p0, Lcom/igrs/opengl/filter/Beauty;->mProgram:I

    const-string v1, "mHeight"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/igrs/opengl/filter/Beauty;->gHHeight:I

    return-void
.end method

.method protected onSetExpandData()V
    .locals 2

    .line 202
    invoke-super {p0}, Lcom/igrs/opengl/filter/AFilter;->onSetExpandData()V

    .line 203
    iget v0, p0, Lcom/igrs/opengl/filter/Beauty;->gHWidth:I

    iget v1, p0, Lcom/igrs/opengl/filter/Beauty;->mWidth:I

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glUniform1i(II)V

    .line 204
    iget v0, p0, Lcom/igrs/opengl/filter/Beauty;->gHHeight:I

    iget v1, p0, Lcom/igrs/opengl/filter/Beauty;->mHeight:I

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glUniform1i(II)V

    .line 205
    iget v0, p0, Lcom/igrs/opengl/filter/Beauty;->gHaaCoef:I

    iget v1, p0, Lcom/igrs/opengl/filter/Beauty;->aaCoef:F

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    .line 206
    iget v0, p0, Lcom/igrs/opengl/filter/Beauty;->gHmixCoef:I

    iget v1, p0, Lcom/igrs/opengl/filter/Beauty;->mixCoef:F

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    .line 207
    iget v0, p0, Lcom/igrs/opengl/filter/Beauty;->gHiternum:I

    iget v1, p0, Lcom/igrs/opengl/filter/Beauty;->iternum:I

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glUniform1i(II)V

    return-void
.end method

.method protected onSizeChanged(II)V
    .locals 2

    .line 195
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "zxq_dbg: beauty-filter onSizeChanged "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "beauty-filter:"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 196
    iput p1, p0, Lcom/igrs/opengl/filter/Beauty;->mWidth:I

    .line 197
    iput p2, p0, Lcom/igrs/opengl/filter/Beauty;->mHeight:I

    return-void
.end method

.method public setFlag(I)V
    .locals 4

    const/4 v0, 0x4

    const/4 v1, 0x3

    const v2, 0x3e947ae1    # 0.29f

    const v3, 0x3f0a3d71    # 0.54f

    packed-switch p1, :pswitch_data_0

    const/4 p1, 0x0

    const/4 v0, 0x0

    .line 182
    invoke-direct {p0, p1, v0, v0}, Lcom/igrs/opengl/filter/Beauty;->a(IFF)V

    goto :goto_0

    :pswitch_0
    const p1, 0x3f30a3d7    # 0.69f

    .line 179
    invoke-direct {p0, v0, v2, p1}, Lcom/igrs/opengl/filter/Beauty;->a(IFF)V

    goto :goto_0

    :pswitch_1
    const p1, 0x3e051eb8    # 0.13f

    .line 176
    invoke-direct {p0, v0, p1, v3}, Lcom/igrs/opengl/filter/Beauty;->a(IFF)V

    goto :goto_0

    :pswitch_2
    const/high16 p1, 0x3e800000    # 0.25f

    .line 173
    invoke-direct {p0, v1, p1, v3}, Lcom/igrs/opengl/filter/Beauty;->a(IFF)V

    goto :goto_0

    :pswitch_3
    const p1, 0x3e2e147b    # 0.17f

    const v0, 0x3ec7ae14    # 0.39f

    .line 170
    invoke-direct {p0, v1, p1, v0}, Lcom/igrs/opengl/filter/Beauty;->a(IFF)V

    goto :goto_0

    :pswitch_4
    const/4 p1, 0x2

    .line 167
    invoke-direct {p0, p1, v2, v3}, Lcom/igrs/opengl/filter/Beauty;->a(IFF)V

    goto :goto_0

    :pswitch_5
    const/4 p1, 0x1

    const v0, 0x3e428f5c    # 0.19f

    .line 164
    invoke-direct {p0, p1, v0, v3}, Lcom/igrs/opengl/filter/Beauty;->a(IFF)V

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
