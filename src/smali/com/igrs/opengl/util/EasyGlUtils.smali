.class public final enum Lcom/igrs/opengl/util/EasyGlUtils;
.super Ljava/lang/Enum;
.source "EasyGlUtils.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/igrs/opengl/util/EasyGlUtils;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/igrs/opengl/util/EasyGlUtils;


# direct methods
.method private static synthetic $values()[Lcom/igrs/opengl/util/EasyGlUtils;
    .locals 1

    const/4 v0, 0x0

    new-array v0, v0, [Lcom/igrs/opengl/util/EasyGlUtils;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 15
    invoke-static {}, Lcom/igrs/opengl/util/EasyGlUtils;->$values()[Lcom/igrs/opengl/util/EasyGlUtils;

    move-result-object v0

    sput-object v0, Lcom/igrs/opengl/util/EasyGlUtils;->$VALUES:[Lcom/igrs/opengl/util/EasyGlUtils;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 17
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static bindFrameTexture(II)V
    .locals 3

    const v0, 0x8d40

    .line 51
    invoke-static {v0, p0}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    const/16 p0, 0xde1

    const/4 v1, 0x0

    const v2, 0x8ce0

    .line 52
    invoke-static {v0, v2, p0, p1, v1}, Landroid/opengl/GLES20;->glFramebufferTexture2D(IIIII)V

    return-void
.end method

.method public static genTexturesWithParameter(I[IIIII)V
    .locals 14

    .line 41
    invoke-static/range {p0 .. p2}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/16 v2, 0xde1

    move v3, p0

    if-ge v1, v3, :cond_0

    .line 43
    aget v4, p1, v1

    invoke-static {v2, v4}, Landroid/opengl/GLES20;->glBindTexture(II)V

    const/16 v5, 0xde1

    const/4 v6, 0x0

    const/4 v10, 0x0

    const/16 v12, 0x1401

    const/4 v13, 0x0

    move/from16 v7, p3

    move/from16 v8, p4

    move/from16 v9, p5

    move/from16 v11, p3

    .line 44
    invoke-static/range {v5 .. v13}, Landroid/opengl/GLES20;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    .line 45
    invoke-static {}, Lcom/igrs/opengl/util/EasyGlUtils;->useTexParameter()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 47
    :cond_0
    invoke-static {v2, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    return-void
.end method

.method public static unBindFrameBuffer()V
    .locals 2

    const v0, 0x8d40

    const/4 v1, 0x0

    .line 56
    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glBindFramebuffer(II)V

    return-void
.end method

.method public static useTexParameter()V
    .locals 3

    const/16 v0, 0x2801

    const/high16 v1, 0x46180000    # 9728.0f

    const/16 v2, 0xde1

    .line 23
    invoke-static {v2, v0, v1}, Landroid/opengl/GLES20;->glTexParameterf(IIF)V

    const/16 v0, 0x2800

    const v1, 0x46180400    # 9729.0f

    .line 25
    invoke-static {v2, v0, v1}, Landroid/opengl/GLES20;->glTexParameterf(IIF)V

    const/16 v0, 0x2802

    const v1, 0x47012f00    # 33071.0f

    .line 27
    invoke-static {v2, v0, v1}, Landroid/opengl/GLES20;->glTexParameterf(IIF)V

    const/16 v0, 0x2803

    .line 29
    invoke-static {v2, v0, v1}, Landroid/opengl/GLES20;->glTexParameterf(IIF)V

    return-void
.end method

.method public static useTexParameter(IIII)V
    .locals 2

    const/16 v0, 0x2802

    int-to-float p0, p0

    const/16 v1, 0xde1

    .line 34
    invoke-static {v1, v0, p0}, Landroid/opengl/GLES20;->glTexParameterf(IIF)V

    const/16 p0, 0x2803

    int-to-float p1, p1

    .line 35
    invoke-static {v1, p0, p1}, Landroid/opengl/GLES20;->glTexParameterf(IIF)V

    const/16 p0, 0x2801

    int-to-float p1, p2

    .line 36
    invoke-static {v1, p0, p1}, Landroid/opengl/GLES20;->glTexParameterf(IIF)V

    const/16 p0, 0x2800

    int-to-float p1, p3

    .line 37
    invoke-static {v1, p0, p1}, Landroid/opengl/GLES20;->glTexParameterf(IIF)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/igrs/opengl/util/EasyGlUtils;
    .locals 1

    .line 15
    const-class v0, Lcom/igrs/opengl/util/EasyGlUtils;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/igrs/opengl/util/EasyGlUtils;

    return-object p0
.end method

.method public static values()[Lcom/igrs/opengl/util/EasyGlUtils;
    .locals 1

    .line 15
    sget-object v0, Lcom/igrs/opengl/util/EasyGlUtils;->$VALUES:[Lcom/igrs/opengl/util/EasyGlUtils;

    invoke-virtual {v0}, [Lcom/igrs/opengl/util/EasyGlUtils;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/igrs/opengl/util/EasyGlUtils;

    return-object v0
.end method
