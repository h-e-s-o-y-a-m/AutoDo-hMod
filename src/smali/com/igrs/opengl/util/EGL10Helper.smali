.class public Lcom/igrs/opengl/util/EGL10Helper;
.super Ljava/lang/Object;
.source "EGL10Helper.java"

# interfaces
.implements Lcom/igrs/opengl/util/EGLHelper;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/igrs/opengl/util/EGLHelper<",
        "Ljavax/microedition/khronos/egl/EGLContext;",
        ">;"
    }
.end annotation


# static fields
.field private static final ATTRIBUTES_FOR_OFFSCREEN_SURFACE:[I

.field private static final ATTRIBUTES_FOR_SURFACE:[I

.field private static final EGL_CONTEXT_CLIENT_VERSION:I = 0x3098

.field private static final EGL_OPENGL_ES2_BIT:I = 0x4

.field private static final EGL_RECORDABLE_ANDROID:I = 0x3142

.field private static final TAG:Ljava/lang/String; = "EGL10Helper"


# instance fields
.field private mEGL:Ljavax/microedition/khronos/egl/EGL10;

.field private mEGLConfig:Ljavax/microedition/khronos/egl/EGLConfig;

.field private mEGLContext:Ljavax/microedition/khronos/egl/EGLContext;

.field private mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

.field private mEGLSurface:Ljavax/microedition/khronos/egl/EGLSurface;

.field private final mHeight:I

.field private final mWidth:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x11

    new-array v0, v0, [I

    .line 17
    fill-array-data v0, :array_0

    sput-object v0, Lcom/igrs/opengl/util/EGL10Helper;->ATTRIBUTES_FOR_OFFSCREEN_SURFACE:[I

    const/16 v0, 0x13

    new-array v0, v0, [I

    .line 28
    fill-array-data v0, :array_1

    sput-object v0, Lcom/igrs/opengl/util/EGL10Helper;->ATTRIBUTES_FOR_SURFACE:[I

    return-void

    nop

    :array_0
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
        0x3038
    .end array-data

    :array_1
    .array-data 4
        0x3033
        0x4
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

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    sget-object v0, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_DISPLAY:Ljavax/microedition/khronos/egl/EGLDisplay;

    iput-object v0, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    .line 43
    sget-object v0, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_CONTEXT:Ljavax/microedition/khronos/egl/EGLContext;

    iput-object v0, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGLContext:Ljavax/microedition/khronos/egl/EGLContext;

    .line 44
    sget-object v0, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_SURFACE:Ljavax/microedition/khronos/egl/EGLSurface;

    iput-object v0, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGLSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    .line 49
    iput p1, p0, Lcom/igrs/opengl/util/EGL10Helper;->mWidth:I

    .line 50
    iput p2, p0, Lcom/igrs/opengl/util/EGL10Helper;->mHeight:I

    return-void
.end method

.method public static createEGLSurface(Ljavax/microedition/khronos/egl/EGLConfig;Ljavax/microedition/khronos/egl/EGLContext;Landroid/view/Surface;II)Lcom/igrs/opengl/util/EGL10Helper;
    .locals 1

    .line 54
    new-instance v0, Lcom/igrs/opengl/util/EGL10Helper;

    invoke-direct {v0, p3, p4}, Lcom/igrs/opengl/util/EGL10Helper;-><init>(II)V

    .line 55
    invoke-direct {v0, p0, p1, p2}, Lcom/igrs/opengl/util/EGL10Helper;->initialize(Ljavax/microedition/khronos/egl/EGLConfig;Ljavax/microedition/khronos/egl/EGLContext;Landroid/view/Surface;)Z

    move-result p0

    if-eqz p0, :cond_0

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private initialize(Ljavax/microedition/khronos/egl/EGLConfig;Ljavax/microedition/khronos/egl/EGLContext;Landroid/view/Surface;)Z
    .locals 9

    .line 100
    invoke-static {}, Ljavax/microedition/khronos/egl/EGLContext;->getEGL()Ljavax/microedition/khronos/egl/EGL;

    move-result-object v0

    check-cast v0, Ljavax/microedition/khronos/egl/EGL10;

    iput-object v0, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGL:Ljavax/microedition/khronos/egl/EGL10;

    .line 101
    sget-object v1, Ljavax/microedition/khronos/egl/EGL10;->EGL_DEFAULT_DISPLAY:Ljava/lang/Object;

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/egl/EGL10;->eglGetDisplay(Ljava/lang/Object;)Ljavax/microedition/khronos/egl/EGLDisplay;

    move-result-object v0

    iput-object v0, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    .line 102
    iget-object v1, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGL:Ljavax/microedition/khronos/egl/EGL10;

    const/4 v2, 0x2

    new-array v3, v2, [I

    invoke-interface {v1, v0, v3}, Ljavax/microedition/khronos/egl/EGL10;->eglInitialize(Ljavax/microedition/khronos/egl/EGLDisplay;[I)Z

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p1, :cond_1

    new-array v8, v0, [I

    new-array p1, v0, [Ljavax/microedition/khronos/egl/EGLConfig;

    if-nez p3, :cond_0

    .line 106
    sget-object v3, Lcom/igrs/opengl/util/EGL10Helper;->ATTRIBUTES_FOR_OFFSCREEN_SURFACE:[I

    goto :goto_0

    :cond_0
    sget-object v3, Lcom/igrs/opengl/util/EGL10Helper;->ATTRIBUTES_FOR_SURFACE:[I

    :goto_0
    move-object v5, v3

    .line 107
    iget-object v3, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGL:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v4, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    const/4 v7, 0x1

    move-object v6, p1

    invoke-interface/range {v3 .. v8}, Ljavax/microedition/khronos/egl/EGL10;->eglChooseConfig(Ljavax/microedition/khronos/egl/EGLDisplay;[I[Ljavax/microedition/khronos/egl/EGLConfig;I[I)Z

    aget-object p1, p1, v1

    .line 108
    iput-object p1, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGLConfig:Ljavax/microedition/khronos/egl/EGLConfig;

    goto :goto_1

    .line 110
    :cond_1
    iput-object p1, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGLConfig:Ljavax/microedition/khronos/egl/EGLConfig;

    :goto_1
    const/4 p1, 0x3

    new-array v3, p1, [I

    .line 114
    fill-array-data v3, :array_0

    if-nez p2, :cond_2

    .line 120
    sget-object p2, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_CONTEXT:Ljavax/microedition/khronos/egl/EGLContext;

    .line 122
    :cond_2
    iget-object v4, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGL:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v5, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v6, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGLConfig:Ljavax/microedition/khronos/egl/EGLConfig;

    invoke-interface {v4, v5, v6, p2, v3}, Ljavax/microedition/khronos/egl/EGL10;->eglCreateContext(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;Ljavax/microedition/khronos/egl/EGLContext;[I)Ljavax/microedition/khronos/egl/EGLContext;

    move-result-object p2

    iput-object p2, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGLContext:Ljavax/microedition/khronos/egl/EGLContext;

    .line 123
    sget-object v3, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_CONTEXT:Ljavax/microedition/khronos/egl/EGLContext;

    if-ne p2, v3, :cond_3

    .line 124
    invoke-virtual {p0}, Lcom/igrs/opengl/util/EGL10Helper;->checkEglError()V

    return v1

    :cond_3
    const/4 p2, 0x5

    new-array p2, p2, [I

    const/16 v3, 0x3057

    aput v3, p2, v1

    .line 128
    iget v3, p0, Lcom/igrs/opengl/util/EGL10Helper;->mWidth:I

    aput v3, p2, v0

    const/16 v3, 0x3056

    aput v3, p2, v2

    iget v2, p0, Lcom/igrs/opengl/util/EGL10Helper;->mHeight:I

    aput v2, p2, p1

    const/4 p1, 0x4

    const/16 v2, 0x3038

    aput v2, p2, p1

    if-nez p3, :cond_4

    .line 134
    iget-object p1, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGL:Ljavax/microedition/khronos/egl/EGL10;

    iget-object p3, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v2, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGLConfig:Ljavax/microedition/khronos/egl/EGLConfig;

    invoke-interface {p1, p3, v2, p2}, Ljavax/microedition/khronos/egl/EGL10;->eglCreatePbufferSurface(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;[I)Ljavax/microedition/khronos/egl/EGLSurface;

    move-result-object p1

    iput-object p1, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGLSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    goto :goto_2

    .line 135
    :cond_4
    iget-object p1, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGL:Ljavax/microedition/khronos/egl/EGL10;

    iget-object p2, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v2, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGLConfig:Ljavax/microedition/khronos/egl/EGLConfig;

    const/4 v3, 0x0

    invoke-interface {p1, p2, v2, p3, v3}, Ljavax/microedition/khronos/egl/EGL10;->eglCreateWindowSurface(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;Ljava/lang/Object;[I)Ljavax/microedition/khronos/egl/EGLSurface;

    move-result-object p1

    iput-object p1, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGLSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    .line 136
    :goto_2
    iget-object p1, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGLSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    sget-object p2, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_SURFACE:Ljavax/microedition/khronos/egl/EGLSurface;

    if-ne p1, p2, :cond_5

    .line 137
    invoke-virtual {p0}, Lcom/igrs/opengl/util/EGL10Helper;->checkEglError()V

    return v1

    .line 141
    :cond_5
    iget-object p1, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGL:Ljavax/microedition/khronos/egl/EGL10;

    iget-object p2, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object p3, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGLSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    iget-object v2, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGLContext:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-interface {p1, p2, p3, p3, v2}, Ljavax/microedition/khronos/egl/EGL10;->eglMakeCurrent(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLContext;)Z

    move-result p1

    if-nez p1, :cond_6

    .line 142
    invoke-virtual {p0}, Lcom/igrs/opengl/util/EGL10Helper;->checkEglError()V

    return v1

    :cond_6
    return v0

    nop

    :array_0
    .array-data 4
        0x3098
        0x2
        0x3038
    .end array-data
.end method


# virtual methods
.method public checkEglError()V
    .locals 3

    .line 154
    iget-object v0, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGL:Ljavax/microedition/khronos/egl/EGL10;

    invoke-interface {v0}, Ljavax/microedition/khronos/egl/EGL10;->eglGetError()I

    move-result v0

    const/16 v1, 0x3000

    if-eq v0, v1, :cond_0

    .line 156
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "EGL error: 0x"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "EGL10Helper"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method public destroy()V
    .locals 5

    .line 76
    iget-object v0, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    sget-object v1, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_DISPLAY:Ljavax/microedition/khronos/egl/EGLDisplay;

    if-eq v0, v1, :cond_2

    .line 77
    iget-object v0, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGL:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v1, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    sget-object v2, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_SURFACE:Ljavax/microedition/khronos/egl/EGLSurface;

    sget-object v3, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_SURFACE:Ljavax/microedition/khronos/egl/EGLSurface;

    sget-object v4, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_CONTEXT:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-interface {v0, v1, v2, v3, v4}, Ljavax/microedition/khronos/egl/EGL10;->eglMakeCurrent(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLContext;)Z

    .line 79
    iget-object v0, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGLSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    sget-object v1, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_SURFACE:Ljavax/microedition/khronos/egl/EGLSurface;

    if-eq v0, v1, :cond_0

    .line 80
    iget-object v0, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGL:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v1, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v2, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGLSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    invoke-interface {v0, v1, v2}, Ljavax/microedition/khronos/egl/EGL10;->eglDestroySurface(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;)Z

    .line 81
    sget-object v0, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_SURFACE:Ljavax/microedition/khronos/egl/EGLSurface;

    iput-object v0, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGLSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    .line 83
    :cond_0
    iget-object v0, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGLContext:Ljavax/microedition/khronos/egl/EGLContext;

    sget-object v1, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_CONTEXT:Ljavax/microedition/khronos/egl/EGLContext;

    if-eq v0, v1, :cond_1

    .line 84
    iget-object v0, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGL:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v1, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v2, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGLContext:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-interface {v0, v1, v2}, Ljavax/microedition/khronos/egl/EGL10;->eglDestroyContext(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLContext;)Z

    .line 85
    sget-object v0, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_CONTEXT:Ljavax/microedition/khronos/egl/EGLContext;

    iput-object v0, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGLContext:Ljavax/microedition/khronos/egl/EGLContext;

    .line 87
    :cond_1
    iget-object v0, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGL:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v1, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/egl/EGL10;->eglTerminate(Ljavax/microedition/khronos/egl/EGLDisplay;)Z

    .line 88
    invoke-virtual {p0}, Lcom/igrs/opengl/util/EGL10Helper;->checkEglError()V

    .line 90
    :cond_2
    sget-object v0, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_DISPLAY:Ljavax/microedition/khronos/egl/EGLDisplay;

    iput-object v0, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    return-void
.end method

.method public bridge synthetic getContext()Ljava/lang/Object;
    .locals 1

    .line 12
    invoke-virtual {p0}, Lcom/igrs/opengl/util/EGL10Helper;->getContext()Ljavax/microedition/khronos/egl/EGLContext;

    move-result-object v0

    return-object v0
.end method

.method public getContext()Ljavax/microedition/khronos/egl/EGLContext;
    .locals 1

    .line 150
    iget-object v0, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGLContext:Ljavax/microedition/khronos/egl/EGLContext;

    return-object v0
.end method

.method public makeCurrent()V
    .locals 4

    .line 71
    iget-object v0, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGL:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v1, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v2, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGLSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    iget-object v3, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGLContext:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-interface {v0, v1, v2, v2, v3}, Ljavax/microedition/khronos/egl/EGL10;->eglMakeCurrent(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLContext;)Z

    .line 72
    invoke-virtual {p0}, Lcom/igrs/opengl/util/EGL10Helper;->checkEglError()V

    return-void
.end method

.method public swapBuffers()Z
    .locals 3

    .line 64
    iget-object v0, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGL:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v1, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v2, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGLSurface:Ljavax/microedition/khronos/egl/EGLSurface;

    invoke-interface {v0, v1, v2}, Ljavax/microedition/khronos/egl/EGL10;->eglSwapBuffers(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;)Z

    move-result v0

    .line 65
    invoke-virtual {p0}, Lcom/igrs/opengl/util/EGL10Helper;->checkEglError()V

    return v0
.end method

.method public unmakeCurrent()V
    .locals 5

    .line 94
    iget-object v0, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    sget-object v1, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_DISPLAY:Ljavax/microedition/khronos/egl/EGLDisplay;

    if-eq v0, v1, :cond_0

    .line 95
    iget-object v0, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGL:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v1, p0, Lcom/igrs/opengl/util/EGL10Helper;->mEGLDisplay:Ljavax/microedition/khronos/egl/EGLDisplay;

    sget-object v2, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_SURFACE:Ljavax/microedition/khronos/egl/EGLSurface;

    sget-object v3, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_SURFACE:Ljavax/microedition/khronos/egl/EGLSurface;

    sget-object v4, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_CONTEXT:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-interface {v0, v1, v2, v3, v4}, Ljavax/microedition/khronos/egl/EGL10;->eglMakeCurrent(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLContext;)Z

    :cond_0
    return-void
.end method
