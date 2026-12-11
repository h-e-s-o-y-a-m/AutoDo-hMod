.class public Lcom/igrs/opengl/util/EGL14Helper;
.super Ljava/lang/Object;
.source "EGL14Helper.java"

# interfaces
.implements Lcom/igrs/opengl/util/EGLHelper;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/igrs/opengl/util/EGLHelper<",
        "Landroid/opengl/EGLContext;",
        ">;"
    }
.end annotation


# static fields
.field private static final ATTRIBUTE_LIST_FOR_OFFSCREEN_SURFACE:[I

.field private static final ATTRIBUTE_LIST_FOR_SURFACE:[I

.field private static final EGL_RECORDABLE_ANDROID:I = 0x3142

.field private static final GLES_VERSION:I = 0x2

.field private static final TAG:Ljava/lang/String; = "EGL14Helper"


# instance fields
.field private mEGLConfig:Landroid/opengl/EGLConfig;

.field private mEGLContext:Landroid/opengl/EGLContext;

.field private mEGLDisplay:Landroid/opengl/EGLDisplay;

.field private mEGLSurface:Landroid/opengl/EGLSurface;

.field private final mHeight:I

.field private final mWidth:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x11

    new-array v0, v0, [I

    .line 19
    fill-array-data v0, :array_0

    sput-object v0, Lcom/igrs/opengl/util/EGL14Helper;->ATTRIBUTE_LIST_FOR_SURFACE:[I

    const/16 v0, 0x13

    new-array v0, v0, [I

    .line 30
    fill-array-data v0, :array_1

    sput-object v0, Lcom/igrs/opengl/util/EGL14Helper;->ATTRIBUTE_LIST_FOR_OFFSCREEN_SURFACE:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x3024
        0x8
        0x3023
        0x8
        0x3022
        0x8
        0x3021
        0x8
        0x3025
        0x0
        0x3026
        0x0
        0x3040
        0x4
        0x3142
        0x1
        0x3038
    .end array-data

    :array_1
    .array-data 4
        0x3033
        0x1
        0x3024
        0x8
        0x3023
        0x8
        0x3022
        0x8
        0x3021
        0x8
        0x3025
        0x0
        0x3026
        0x0
        0x3040
        0x4
        0x3142
        0x1
        0x3038
    .end array-data
.end method

.method private constructor <init>(II)V
    .locals 1

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 44
    iput-object v0, p0, Lcom/igrs/opengl/util/EGL14Helper;->mEGLConfig:Landroid/opengl/EGLConfig;

    .line 45
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    iput-object v0, p0, Lcom/igrs/opengl/util/EGL14Helper;->mEGLDisplay:Landroid/opengl/EGLDisplay;

    .line 46
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    iput-object v0, p0, Lcom/igrs/opengl/util/EGL14Helper;->mEGLContext:Landroid/opengl/EGLContext;

    .line 50
    iput p1, p0, Lcom/igrs/opengl/util/EGL14Helper;->mWidth:I

    .line 51
    iput p2, p0, Lcom/igrs/opengl/util/EGL14Helper;->mHeight:I

    return-void
.end method

.method private checkEGLError()V
    .locals 4

    .line 177
    invoke-static {}, Landroid/opengl/EGL14;->eglGetError()I

    move-result v0

    const/16 v1, 0x3000

    if-ne v0, v1, :cond_0

    return-void

    .line 179
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "EGL error:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "EGL14Helper"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 180
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, ": EGL error: 0x"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static createEGLSurface(Landroid/opengl/EGLConfig;Landroid/opengl/EGLContext;Landroid/view/Surface;II)Lcom/igrs/opengl/util/EGL14Helper;
    .locals 1

    .line 55
    new-instance v0, Lcom/igrs/opengl/util/EGL14Helper;

    invoke-direct {v0, p3, p4}, Lcom/igrs/opengl/util/EGL14Helper;-><init>(II)V

    .line 56
    invoke-direct {v0, p0, p1, p2}, Lcom/igrs/opengl/util/EGL14Helper;->initialize(Landroid/opengl/EGLConfig;Landroid/opengl/EGLContext;Landroid/view/Surface;)Z

    move-result p0

    if-eqz p0, :cond_0

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private initialize(Landroid/opengl/EGLConfig;Landroid/opengl/EGLContext;Landroid/view/Surface;)Z
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    const/4 v3, 0x0

    .line 100
    invoke-static {v3}, Landroid/opengl/EGL14;->eglGetDisplay(I)Landroid/opengl/EGLDisplay;

    move-result-object v4

    iput-object v4, v0, Lcom/igrs/opengl/util/EGL14Helper;->mEGLDisplay:Landroid/opengl/EGLDisplay;

    .line 101
    sget-object v5, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    if-eq v4, v5, :cond_8

    const/4 v4, 0x2

    new-array v5, v4, [I

    .line 106
    iget-object v6, v0, Lcom/igrs/opengl/util/EGL14Helper;->mEGLDisplay:Landroid/opengl/EGLDisplay;

    const/4 v7, 0x1

    invoke-static {v6, v5, v3, v5, v7}, Landroid/opengl/EGL14;->eglInitialize(Landroid/opengl/EGLDisplay;[II[II)Z

    move-result v5

    if-eqz v5, :cond_7

    if-eqz v1, :cond_0

    .line 112
    iput-object v1, v0, Lcom/igrs/opengl/util/EGL14Helper;->mEGLConfig:Landroid/opengl/EGLConfig;

    goto :goto_1

    :cond_0
    new-array v1, v7, [Landroid/opengl/EGLConfig;

    new-array v14, v7, [I

    if-nez v2, :cond_1

    .line 116
    sget-object v5, Lcom/igrs/opengl/util/EGL14Helper;->ATTRIBUTE_LIST_FOR_OFFSCREEN_SURFACE:[I

    goto :goto_0

    :cond_1
    sget-object v5, Lcom/igrs/opengl/util/EGL14Helper;->ATTRIBUTE_LIST_FOR_SURFACE:[I

    :goto_0
    move-object v9, v5

    .line 117
    iget-object v8, v0, Lcom/igrs/opengl/util/EGL14Helper;->mEGLDisplay:Landroid/opengl/EGLDisplay;

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v15, 0x0

    const/4 v13, 0x1

    move-object v11, v1

    invoke-static/range {v8 .. v15}, Landroid/opengl/EGL14;->eglChooseConfig(Landroid/opengl/EGLDisplay;[II[Landroid/opengl/EGLConfig;II[II)Z

    move-result v5

    if-nez v5, :cond_2

    return v3

    :cond_2
    aget-object v1, v1, v3

    .line 120
    iput-object v1, v0, Lcom/igrs/opengl/util/EGL14Helper;->mEGLConfig:Landroid/opengl/EGLConfig;

    :goto_1
    if-nez p2, :cond_3

    .line 124
    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    goto :goto_2

    :cond_3
    move-object/from16 v1, p2

    :goto_2
    const/4 v5, 0x3

    new-array v6, v5, [I

    .line 126
    fill-array-data v6, :array_0

    .line 130
    iget-object v8, v0, Lcom/igrs/opengl/util/EGL14Helper;->mEGLDisplay:Landroid/opengl/EGLDisplay;

    iget-object v9, v0, Lcom/igrs/opengl/util/EGL14Helper;->mEGLConfig:Landroid/opengl/EGLConfig;

    invoke-static {v8, v9, v1, v6, v3}, Landroid/opengl/EGL14;->eglCreateContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Landroid/opengl/EGLContext;[II)Landroid/opengl/EGLContext;

    move-result-object v1

    iput-object v1, v0, Lcom/igrs/opengl/util/EGL14Helper;->mEGLContext:Landroid/opengl/EGLContext;

    .line 131
    sget-object v6, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    if-ne v1, v6, :cond_4

    .line 132
    invoke-direct/range {p0 .. p0}, Lcom/igrs/opengl/util/EGL14Helper;->checkEGLError()V

    return v3

    :cond_4
    const/16 v1, 0x3038

    if-nez v2, :cond_5

    const/4 v2, 0x5

    new-array v2, v2, [I

    const/16 v6, 0x3057

    aput v6, v2, v3

    .line 137
    iget v6, v0, Lcom/igrs/opengl/util/EGL14Helper;->mWidth:I

    aput v6, v2, v7

    const/16 v6, 0x3056

    aput v6, v2, v4

    iget v4, v0, Lcom/igrs/opengl/util/EGL14Helper;->mHeight:I

    aput v4, v2, v5

    const/4 v4, 0x4

    aput v1, v2, v4

    .line 142
    iget-object v1, v0, Lcom/igrs/opengl/util/EGL14Helper;->mEGLDisplay:Landroid/opengl/EGLDisplay;

    iget-object v4, v0, Lcom/igrs/opengl/util/EGL14Helper;->mEGLConfig:Landroid/opengl/EGLConfig;

    invoke-static {v1, v4, v2, v3}, Landroid/opengl/EGL14;->eglCreatePbufferSurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;[II)Landroid/opengl/EGLSurface;

    move-result-object v1

    iput-object v1, v0, Lcom/igrs/opengl/util/EGL14Helper;->mEGLSurface:Landroid/opengl/EGLSurface;

    goto :goto_3

    :cond_5
    new-array v4, v7, [I

    aput v1, v4, v3

    .line 145
    iget-object v1, v0, Lcom/igrs/opengl/util/EGL14Helper;->mEGLDisplay:Landroid/opengl/EGLDisplay;

    iget-object v5, v0, Lcom/igrs/opengl/util/EGL14Helper;->mEGLConfig:Landroid/opengl/EGLConfig;

    invoke-static {v1, v5, v2, v4, v3}, Landroid/opengl/EGL14;->eglCreateWindowSurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Ljava/lang/Object;[II)Landroid/opengl/EGLSurface;

    move-result-object v1

    iput-object v1, v0, Lcom/igrs/opengl/util/EGL14Helper;->mEGLSurface:Landroid/opengl/EGLSurface;

    .line 148
    :goto_3
    invoke-direct/range {p0 .. p0}, Lcom/igrs/opengl/util/EGL14Helper;->checkEGLError()V

    .line 149
    iget-object v1, v0, Lcom/igrs/opengl/util/EGL14Helper;->mEGLDisplay:Landroid/opengl/EGLDisplay;

    iget-object v2, v0, Lcom/igrs/opengl/util/EGL14Helper;->mEGLSurface:Landroid/opengl/EGLSurface;

    iget-object v4, v0, Lcom/igrs/opengl/util/EGL14Helper;->mEGLContext:Landroid/opengl/EGLContext;

    invoke-static {v1, v2, v2, v4}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    move-result v1

    if-nez v1, :cond_6

    .line 150
    invoke-direct/range {p0 .. p0}, Lcom/igrs/opengl/util/EGL14Helper;->checkEGLError()V

    return v3

    :cond_6
    return v7

    :cond_7
    const/4 v1, 0x0

    .line 107
    iput-object v1, v0, Lcom/igrs/opengl/util/EGL14Helper;->mEGLDisplay:Landroid/opengl/EGLDisplay;

    .line 108
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "unable to initialize EGL14"

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 102
    :cond_8
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "unable to get EGL14 display"

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    nop

    :array_0
    .array-data 4
        0x3098
        0x2
        0x3038
    .end array-data
.end method


# virtual methods
.method public destroy()V
    .locals 4

    .line 76
    iget-object v0, p0, Lcom/igrs/opengl/util/EGL14Helper;->mEGLDisplay:Landroid/opengl/EGLDisplay;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    if-eq v0, v1, :cond_2

    .line 79
    iget-object v0, p0, Lcom/igrs/opengl/util/EGL14Helper;->mEGLDisplay:Landroid/opengl/EGLDisplay;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v2, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v3, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    invoke-static {v0, v1, v2, v3}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    .line 80
    iget-object v0, p0, Lcom/igrs/opengl/util/EGL14Helper;->mEGLSurface:Landroid/opengl/EGLSurface;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    if-eq v0, v1, :cond_0

    .line 81
    iget-object v0, p0, Lcom/igrs/opengl/util/EGL14Helper;->mEGLDisplay:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/igrs/opengl/util/EGL14Helper;->mEGLSurface:Landroid/opengl/EGLSurface;

    invoke-static {v0, v1}, Landroid/opengl/EGL14;->eglDestroySurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z

    .line 82
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    iput-object v0, p0, Lcom/igrs/opengl/util/EGL14Helper;->mEGLSurface:Landroid/opengl/EGLSurface;

    .line 84
    :cond_0
    iget-object v0, p0, Lcom/igrs/opengl/util/EGL14Helper;->mEGLContext:Landroid/opengl/EGLContext;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    if-eq v0, v1, :cond_1

    .line 85
    iget-object v0, p0, Lcom/igrs/opengl/util/EGL14Helper;->mEGLDisplay:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/igrs/opengl/util/EGL14Helper;->mEGLContext:Landroid/opengl/EGLContext;

    invoke-static {v0, v1}, Landroid/opengl/EGL14;->eglDestroyContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLContext;)Z

    .line 86
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    iput-object v0, p0, Lcom/igrs/opengl/util/EGL14Helper;->mEGLContext:Landroid/opengl/EGLContext;

    .line 88
    :cond_1
    invoke-static {}, Landroid/opengl/EGL14;->eglReleaseThread()Z

    .line 89
    iget-object v0, p0, Lcom/igrs/opengl/util/EGL14Helper;->mEGLDisplay:Landroid/opengl/EGLDisplay;

    invoke-static {v0}, Landroid/opengl/EGL14;->eglTerminate(Landroid/opengl/EGLDisplay;)Z

    .line 91
    :cond_2
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    iput-object v0, p0, Lcom/igrs/opengl/util/EGL14Helper;->mEGLDisplay:Landroid/opengl/EGLDisplay;

    return-void
.end method

.method public getConfig()Landroid/opengl/EGLConfig;
    .locals 1

    .line 173
    iget-object v0, p0, Lcom/igrs/opengl/util/EGL14Helper;->mEGLConfig:Landroid/opengl/EGLConfig;

    return-object v0
.end method

.method public getContext()Landroid/opengl/EGLContext;
    .locals 1

    .line 169
    iget-object v0, p0, Lcom/igrs/opengl/util/EGL14Helper;->mEGLContext:Landroid/opengl/EGLContext;

    return-object v0
.end method

.method public bridge synthetic getContext()Ljava/lang/Object;
    .locals 1

    .line 13
    invoke-virtual {p0}, Lcom/igrs/opengl/util/EGL14Helper;->getContext()Landroid/opengl/EGLContext;

    move-result-object v0

    return-object v0
.end method

.method public makeCurrent()V
    .locals 3

    .line 65
    iget-object v0, p0, Lcom/igrs/opengl/util/EGL14Helper;->mEGLDisplay:Landroid/opengl/EGLDisplay;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    if-ne v0, v1, :cond_0

    const-string v0, "EGL14Helper"

    const-string v1, "NOTE: makeCurrent w/o display"

    .line 67
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 69
    :cond_0
    iget-object v0, p0, Lcom/igrs/opengl/util/EGL14Helper;->mEGLDisplay:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/igrs/opengl/util/EGL14Helper;->mEGLSurface:Landroid/opengl/EGLSurface;

    iget-object v2, p0, Lcom/igrs/opengl/util/EGL14Helper;->mEGLContext:Landroid/opengl/EGLContext;

    invoke-static {v0, v1, v1, v2}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 70
    :cond_1
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "eglMakeCurrent failed"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setPresentationTime(J)V
    .locals 2

    .line 164
    iget-object v0, p0, Lcom/igrs/opengl/util/EGL14Helper;->mEGLDisplay:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/igrs/opengl/util/EGL14Helper;->mEGLSurface:Landroid/opengl/EGLSurface;

    invoke-static {v0, v1, p1, p2}, Landroid/opengl/EGLExt;->eglPresentationTimeANDROID(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;J)Z

    return-void
.end method

.method public swapBuffers()Z
    .locals 2

    .line 96
    iget-object v0, p0, Lcom/igrs/opengl/util/EGL14Helper;->mEGLDisplay:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Lcom/igrs/opengl/util/EGL14Helper;->mEGLSurface:Landroid/opengl/EGLSurface;

    invoke-static {v0, v1}, Landroid/opengl/EGL14;->eglSwapBuffers(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z

    move-result v0

    return v0
.end method

.method public unmakeCurrent()V
    .locals 4

    .line 158
    iget-object v0, p0, Lcom/igrs/opengl/util/EGL14Helper;->mEGLDisplay:Landroid/opengl/EGLDisplay;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_DISPLAY:Landroid/opengl/EGLDisplay;

    if-eq v0, v1, :cond_0

    .line 159
    iget-object v0, p0, Lcom/igrs/opengl/util/EGL14Helper;->mEGLDisplay:Landroid/opengl/EGLDisplay;

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v2, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v3, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    invoke-static {v0, v1, v2, v3}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    :cond_0
    return-void
.end method
