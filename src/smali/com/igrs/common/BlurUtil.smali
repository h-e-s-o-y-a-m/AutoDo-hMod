.class public Lcom/igrs/common/BlurUtil;
.super Ljava/lang/Object;
.source "BlurUtil.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "BlurUtil"


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addDithering(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 13

    .line 287
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    .line 288
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    mul-int v10, v8, v9

    .line 289
    new-array v11, v10, [I

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, v11

    move v3, v8

    move v6, v8

    move v7, v9

    .line 290
    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 292
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v10, :cond_0

    .line 294
    aget v3, v11, v2

    shr-int/lit8 v4, v3, 0x10

    const/16 v5, 0xff

    and-int/2addr v4, v5

    shr-int/lit8 v6, v3, 0x8

    and-int/2addr v6, v5

    and-int/2addr v3, v5

    const/4 v7, 0x3

    .line 299
    invoke-virtual {v0, v7}, Ljava/util/Random;->nextInt(I)I

    move-result v12

    add-int/lit8 v12, v12, -0x1

    add-int/2addr v4, v12

    .line 300
    invoke-virtual {v0, v7}, Ljava/util/Random;->nextInt(I)I

    move-result v12

    add-int/lit8 v12, v12, -0x1

    add-int/2addr v6, v12

    .line 301
    invoke-virtual {v0, v7}, Ljava/util/Random;->nextInt(I)I

    move-result v7

    add-int/lit8 v7, v7, -0x1

    add-int/2addr v3, v7

    .line 304
    invoke-static {v1, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-static {v5, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 305
    invoke-static {v1, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 306
    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-static {v5, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 308
    aget v5, v11, v2

    const/high16 v7, -0x1000000

    and-int/2addr v5, v7

    shl-int/lit8 v4, v4, 0x10

    or-int/2addr v4, v5

    shl-int/lit8 v5, v6, 0x8

    or-int/2addr v4, v5

    or-int/2addr v3, v4

    aput v3, v11, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 311
    :cond_0
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object p0

    invoke-static {v8, v9, p0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p0

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, v11

    move v3, v8

    move v6, v8

    move v7, v9

    .line 312
    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    return-object p0
.end method

.method private static applyBlur([I[III[FIZ)V
    .locals 14

    move/from16 v0, p2

    move/from16 v1, p3

    move/from16 v2, p5

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v1, :cond_4

    move v5, v3

    :goto_1
    if-ge v5, v0, :cond_3

    neg-int v6, v2

    const/4 v7, 0x0

    move v8, v7

    move v9, v8

    move v10, v9

    :goto_2
    if-gt v6, v2, :cond_1

    if-eqz p6, :cond_0

    add-int v11, v5, v6

    .line 459
    invoke-static {v11, v3}, Ljava/lang/Math;->max(II)I

    move-result v11

    add-int/lit8 v12, v0, -0x1

    invoke-static {v11, v12}, Ljava/lang/Math;->min(II)I

    move-result v11

    move v12, v11

    move v11, v4

    goto :goto_3

    :cond_0
    add-int v11, v4, v6

    .line 463
    invoke-static {v11, v3}, Ljava/lang/Math;->max(II)I

    move-result v11

    add-int/lit8 v12, v1, -0x1

    invoke-static {v11, v12}, Ljava/lang/Math;->min(II)I

    move-result v11

    move v12, v5

    :goto_3
    mul-int/2addr v11, v0

    add-int/2addr v11, v12

    .line 466
    aget v11, p0, v11

    add-int v12, v6, v2

    .line 467
    aget v12, p4, v12

    .line 469
    invoke-static {v11}, Landroid/graphics/Color;->red(I)I

    move-result v13

    int-to-float v13, v13

    mul-float/2addr v13, v12

    add-float/2addr v7, v13

    .line 470
    invoke-static {v11}, Landroid/graphics/Color;->green(I)I

    move-result v13

    int-to-float v13, v13

    mul-float/2addr v13, v12

    add-float/2addr v9, v13

    .line 471
    invoke-static {v11}, Landroid/graphics/Color;->blue(I)I

    move-result v11

    int-to-float v11, v11

    mul-float/2addr v11, v12

    add-float/2addr v10, v11

    add-float/2addr v8, v12

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_1
    div-float/2addr v7, v8

    float-to-int v6, v7

    .line 475
    invoke-static {v3, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    const/16 v7, 0xff

    invoke-static {v7, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    div-float/2addr v9, v8

    float-to-int v9, v9

    .line 476
    invoke-static {v3, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    invoke-static {v7, v9}, Ljava/lang/Math;->min(II)I

    move-result v9

    div-float/2addr v10, v8

    float-to-int v8, v10

    .line 477
    invoke-static {v3, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    if-eqz p6, :cond_2

    mul-int v8, v4, v0

    add-int/2addr v8, v5

    .line 480
    invoke-static {v6, v9, v7}, Landroid/graphics/Color;->rgb(III)I

    move-result v6

    aput v6, p1, v8

    goto :goto_4

    :cond_2
    mul-int v8, v5, v0

    add-int/2addr v8, v4

    .line 482
    invoke-static {v6, v9, v7}, Landroid/graphics/Color;->rgb(III)I

    move-result v6

    aput v6, p1, v8

    :goto_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    :cond_4
    return-void
.end method

.method private static createGaussianKernel(I)[F
    .locals 7

    int-to-float v0, p0

    const/high16 v1, 0x40400000    # 3.0f

    div-float/2addr v0, v1

    mul-int/lit8 v1, p0, 0x2

    add-int/lit8 v1, v1, 0x1

    .line 400
    new-array v2, v1, [F

    neg-int v3, p0

    const/4 v4, 0x0

    :goto_0
    if-gt v3, p0, :cond_0

    int-to-float v5, v3

    mul-float/2addr v5, v5

    neg-float v5, v5

    const/high16 v6, 0x40000000    # 2.0f

    mul-float/2addr v6, v0

    mul-float/2addr v6, v0

    div-float/2addr v5, v6

    float-to-double v5, v5

    .line 406
    invoke-static {v5, v6}, Ljava/lang/Math;->exp(D)D

    move-result-wide v5

    double-to-float v5, v5

    add-int v6, v3, p0

    .line 407
    aput v5, v2, v6

    add-float/2addr v4, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_1
    if-ge p0, v1, :cond_1

    .line 413
    aget v0, v2, p0

    div-float/2addr v0, v4

    aput v0, v2, p0

    add-int/lit8 p0, p0, 0x1

    goto :goto_1

    :cond_1
    return-object v2
.end method

.method public static doBlur(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;
    .locals 2

    .line 230
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    div-int/2addr v0, p1

    .line 231
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    div-int/2addr v1, p1

    const/4 p1, 0x0

    .line 229
    invoke-static {p0, v0, v1, p1}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 233
    invoke-static {p0, p2, p1}, Lcom/igrs/common/BlurUtil;->doBlur(Landroid/graphics/Bitmap;IZ)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 234
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    return-object p1
.end method

.method public static doBlur(Landroid/graphics/Bitmap;III)Landroid/graphics/Bitmap;
    .locals 0

    .line 249
    invoke-static {p0, p1, p2}, Landroid/media/ThumbnailUtils;->extractThumbnail(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;

    move-result-object p0

    const/4 p1, 0x1

    .line 250
    invoke-static {p0, p3, p1}, Lcom/igrs/common/BlurUtil;->doBlur(Landroid/graphics/Bitmap;IZ)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 251
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    return-object p1
.end method

.method public static doBlur(Landroid/graphics/Bitmap;IZ)Landroid/graphics/Bitmap;
    .locals 37

    move-object/from16 v0, p0

    move/from16 v1, p1

    .line 35
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v2

    sget-object v3, Landroid/graphics/Bitmap$Config;->HARDWARE:Landroid/graphics/Bitmap$Config;

    const/4 v4, 0x1

    if-ne v2, v3, :cond_0

    .line 37
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-virtual {v0, v2, v4}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_1

    goto :goto_0

    .line 41
    :cond_1
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v2

    invoke-virtual {v0, v2, v4}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    :goto_0
    if-ge v1, v4, :cond_2

    const/4 v0, 0x0

    return-object v0

    .line 50
    :cond_2
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    .line 51
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    mul-int v13, v2, v3

    .line 52
    new-array v14, v13, [I

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v5, v0

    move-object v6, v14

    move v8, v2

    move v11, v2

    move v12, v3

    .line 53
    invoke-virtual/range {v5 .. v12}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    add-int/lit8 v5, v2, -0x1

    add-int/lit8 v6, v3, -0x1

    add-int v7, v1, v1

    add-int/2addr v7, v4

    .line 58
    new-array v8, v13, [I

    .line 59
    new-array v9, v13, [I

    .line 60
    new-array v10, v13, [I

    .line 62
    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v11

    new-array v11, v11, [I

    add-int/lit8 v12, v7, 0x1

    shr-int/2addr v12, v4

    mul-int/2addr v12, v12

    mul-int/lit16 v13, v12, 0x100

    .line 65
    new-array v15, v13, [I

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v13, :cond_3

    .line 67
    div-int v17, v4, v12

    aput v17, v15, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_3
    const/4 v4, 0x2

    new-array v12, v4, [I

    const/4 v13, 0x3

    const/16 v16, 0x1

    aput v13, v12, v16

    const/4 v13, 0x0

    aput v7, v12, v13

    .line 70
    sget-object v13, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v13, v12}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, [[I

    add-int/lit8 v13, v1, 0x1

    const/4 v4, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    :goto_2
    if-ge v4, v3, :cond_8

    move-object/from16 v19, v0

    neg-int v0, v1

    move/from16 v28, v3

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    move v3, v0

    const/4 v0, 0x0

    :goto_3
    const v29, 0xff00

    const/high16 v30, 0xff0000

    if-gt v3, v1, :cond_5

    move/from16 v31, v6

    move-object/from16 v32, v11

    const/4 v6, 0x0

    .line 81
    invoke-static {v3, v6}, Ljava/lang/Math;->max(II)I

    move-result v11

    invoke-static {v5, v11}, Ljava/lang/Math;->min(II)I

    move-result v11

    add-int v11, v17, v11

    aget v11, v14, v11

    add-int v33, v3, v1

    .line 82
    aget-object v33, v12, v33

    and-int v30, v11, v30

    shr-int/lit8 v30, v30, 0x10

    .line 83
    aput v30, v33, v6

    and-int v29, v11, v29

    shr-int/lit8 v29, v29, 0x8

    const/16 v16, 0x1

    .line 84
    aput v29, v33, v16

    and-int/lit16 v11, v11, 0xff

    const/16 v29, 0x2

    .line 85
    aput v11, v33, v29

    .line 91
    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v11

    sub-int v11, v13, v11

    .line 92
    aget v30, v33, v6

    mul-int v6, v30, v11

    add-int/2addr v0, v6

    .line 93
    aget v6, v33, v16

    mul-int v34, v6, v11

    add-int v20, v20, v34

    .line 94
    aget v33, v33, v29

    mul-int v11, v11, v33

    add-int v21, v21, v11

    if-lez v3, :cond_4

    add-int v25, v25, v30

    add-int v26, v26, v6

    add-int v27, v27, v33

    goto :goto_4

    :cond_4
    add-int v22, v22, v30

    add-int v23, v23, v6

    add-int v24, v24, v33

    :goto_4
    add-int/lit8 v3, v3, 0x1

    move/from16 v6, v31

    move-object/from16 v11, v32

    goto :goto_3

    :cond_5
    move/from16 v31, v6

    move-object/from16 v32, v11

    move v3, v0

    move v6, v1

    const/4 v0, 0x0

    :goto_5
    if-ge v0, v2, :cond_7

    .line 107
    aget v11, v15, v3

    aput v11, v8, v17

    .line 108
    aget v11, v15, v20

    aput v11, v9, v17

    .line 109
    aget v11, v15, v21

    aput v11, v10, v17

    sub-int v3, v3, v22

    sub-int v20, v20, v23

    sub-int v21, v21, v24

    sub-int v11, v6, v1

    add-int/2addr v11, v7

    .line 114
    rem-int/2addr v11, v7

    aget-object v11, v12, v11

    const/16 v33, 0x0

    .line 115
    aget v34, v11, v33

    sub-int v22, v22, v34

    const/16 v16, 0x1

    .line 116
    aget v33, v11, v16

    sub-int v23, v23, v33

    const/16 v33, 0x2

    .line 117
    aget v34, v11, v33

    sub-int v24, v24, v34

    if-nez v4, :cond_6

    add-int v33, v0, v1

    move-object/from16 v34, v15

    add-int/lit8 v15, v33, 0x1

    .line 119
    invoke-static {v15, v5}, Ljava/lang/Math;->min(II)I

    move-result v15

    aput v15, v32, v0

    goto :goto_6

    :cond_6
    move-object/from16 v34, v15

    .line 121
    :goto_6
    aget v15, v32, v0

    add-int v15, v18, v15

    aget v15, v14, v15

    and-int v33, v15, v30

    shr-int/lit8 v33, v33, 0x10

    const/16 v35, 0x0

    .line 122
    aput v33, v11, v35

    and-int v35, v15, v29

    shr-int/lit8 v35, v35, 0x8

    const/16 v16, 0x1

    .line 123
    aput v35, v11, v16

    and-int/lit16 v15, v15, 0xff

    const/16 v36, 0x2

    .line 124
    aput v15, v11, v36

    add-int v25, v25, v33

    add-int v26, v26, v35

    add-int v27, v27, v15

    add-int v3, v3, v25

    add-int v20, v20, v26

    add-int v21, v21, v27

    add-int/lit8 v6, v6, 0x1

    .line 140
    rem-int/2addr v6, v7

    .line 141
    rem-int v11, v6, v7

    aget-object v11, v12, v11

    const/4 v15, 0x0

    .line 142
    aget v33, v11, v15

    add-int v22, v22, v33

    const/4 v15, 0x1

    .line 143
    aget v35, v11, v15

    add-int v23, v23, v35

    const/4 v15, 0x2

    .line 144
    aget v11, v11, v15

    add-int v24, v24, v11

    sub-int v25, v25, v33

    sub-int v26, v26, v35

    sub-int v27, v27, v11

    add-int/lit8 v17, v17, 0x1

    add-int/lit8 v0, v0, 0x1

    move-object/from16 v15, v34

    goto/16 :goto_5

    :cond_7
    move-object/from16 v34, v15

    add-int v18, v18, v2

    add-int/lit8 v4, v4, 0x1

    move-object/from16 v0, v19

    move/from16 v3, v28

    move/from16 v6, v31

    move-object/from16 v11, v32

    goto/16 :goto_2

    :cond_8
    move-object/from16 v19, v0

    move/from16 v28, v3

    move/from16 v31, v6

    move-object/from16 v32, v11

    move-object/from16 v34, v15

    const/4 v0, 0x0

    :goto_7
    if-ge v0, v2, :cond_e

    neg-int v3, v1

    mul-int v4, v3, v2

    move/from16 v21, v7

    move-object/from16 v22, v14

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v11, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v20, 0x0

    move v7, v3

    move v14, v4

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_8
    if-gt v7, v1, :cond_b

    move/from16 v23, v2

    const/4 v2, 0x0

    .line 156
    invoke-static {v2, v14}, Ljava/lang/Math;->max(II)I

    move-result v24

    add-int v24, v24, v0

    add-int v25, v7, v1

    .line 157
    aget-object v25, v12, v25

    .line 158
    aget v26, v8, v24

    aput v26, v25, v2

    .line 159
    aget v2, v9, v24

    const/16 v16, 0x1

    aput v2, v25, v16

    .line 160
    aget v2, v10, v24

    const/16 v26, 0x2

    aput v2, v25, v26

    .line 161
    invoke-static {v7}, Ljava/lang/Math;->abs(I)I

    move-result v2

    sub-int v2, v13, v2

    .line 162
    aget v26, v8, v24

    mul-int v26, v26, v2

    add-int v3, v3, v26

    .line 163
    aget v26, v9, v24

    mul-int v26, v26, v2

    add-int v4, v4, v26

    .line 164
    aget v24, v10, v24

    mul-int v24, v24, v2

    add-int v5, v5, v24

    if-lez v7, :cond_9

    const/4 v2, 0x0

    .line 166
    aget v24, v25, v2

    add-int v17, v17, v24

    const/16 v16, 0x1

    .line 167
    aget v24, v25, v16

    add-int v18, v18, v24

    const/16 v24, 0x2

    .line 168
    aget v25, v25, v24

    add-int v20, v20, v25

    goto :goto_9

    :cond_9
    const/4 v2, 0x0

    const/16 v16, 0x1

    const/16 v24, 0x2

    .line 170
    aget v26, v25, v2

    add-int v6, v6, v26

    .line 171
    aget v2, v25, v16

    add-int/2addr v11, v2

    .line 172
    aget v2, v25, v24

    add-int/2addr v15, v2

    :goto_9
    move/from16 v2, v31

    if-ge v7, v2, :cond_a

    add-int v14, v14, v23

    :cond_a
    add-int/lit8 v7, v7, 0x1

    move/from16 v31, v2

    move/from16 v2, v23

    goto :goto_8

    :cond_b
    move/from16 v23, v2

    move/from16 v2, v31

    move/from16 v24, v0

    move/from16 v25, v1

    move/from16 v14, v28

    const/4 v7, 0x0

    :goto_a
    if-ge v7, v14, :cond_d

    const/high16 v26, -0x1000000

    .line 182
    aget v27, v22, v24

    and-int v26, v27, v26

    aget v27, v34, v3

    shl-int/lit8 v27, v27, 0x10

    or-int v26, v26, v27

    aget v27, v34, v4

    shl-int/lit8 v27, v27, 0x8

    or-int v26, v26, v27

    aget v27, v34, v5

    or-int v26, v26, v27

    aput v26, v22, v24

    sub-int/2addr v3, v6

    sub-int/2addr v4, v11

    sub-int/2addr v5, v15

    sub-int v26, v25, v1

    add-int v26, v26, v21

    .line 187
    rem-int v26, v26, v21

    aget-object v26, v12, v26

    const/16 v27, 0x0

    .line 188
    aget v28, v26, v27

    sub-int v6, v6, v28

    const/16 v16, 0x1

    .line 189
    aget v27, v26, v16

    sub-int v11, v11, v27

    const/16 v27, 0x2

    .line 190
    aget v28, v26, v27

    sub-int v15, v15, v28

    if-nez v0, :cond_c

    add-int v1, v7, v13

    .line 192
    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    mul-int v1, v1, v23

    aput v1, v32, v7

    .line 194
    :cond_c
    aget v1, v32, v7

    add-int/2addr v1, v0

    .line 195
    aget v27, v8, v1

    const/16 v28, 0x0

    aput v27, v26, v28

    .line 196
    aget v28, v9, v1

    const/16 v16, 0x1

    aput v28, v26, v16

    .line 197
    aget v1, v10, v1

    const/16 v29, 0x2

    aput v1, v26, v29

    add-int v17, v17, v27

    add-int v18, v18, v28

    add-int v20, v20, v1

    add-int v3, v3, v17

    add-int v4, v4, v18

    add-int v5, v5, v20

    add-int/lit8 v25, v25, 0x1

    .line 204
    rem-int v25, v25, v21

    .line 205
    aget-object v1, v12, v25

    const/16 v26, 0x0

    .line 206
    aget v27, v1, v26

    add-int v6, v6, v27

    const/16 v16, 0x1

    .line 207
    aget v28, v1, v16

    add-int v11, v11, v28

    const/16 v29, 0x2

    .line 208
    aget v1, v1, v29

    add-int/2addr v15, v1

    sub-int v17, v17, v27

    sub-int v18, v18, v28

    sub-int v20, v20, v1

    add-int v24, v24, v23

    add-int/lit8 v7, v7, 0x1

    move/from16 v1, p1

    goto/16 :goto_a

    :cond_d
    const/16 v16, 0x1

    const/16 v26, 0x0

    const/16 v29, 0x2

    add-int/lit8 v0, v0, 0x1

    move/from16 v1, p1

    move/from16 v31, v2

    move/from16 v28, v14

    move/from16 v7, v21

    move-object/from16 v14, v22

    move/from16 v2, v23

    goto/16 :goto_7

    :cond_e
    move/from16 v23, v2

    move-object/from16 v22, v14

    move/from16 v14, v28

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object/from16 v5, v19

    move-object/from16 v6, v22

    move/from16 v8, v23

    move/from16 v11, v23

    move v12, v14

    .line 215
    invoke-virtual/range {v5 .. v12}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    return-object v19
.end method

.method public static gaussianBlur(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;
    .locals 17

    move-object/from16 v0, p0

    move/from16 v1, p1

    .line 320
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v2

    sget-object v3, Landroid/graphics/Bitmap$Config;->HARDWARE:Landroid/graphics/Bitmap$Config;

    const/4 v4, 0x1

    if-ne v2, v3, :cond_0

    .line 321
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-virtual {v0, v2, v4}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_0

    .line 323
    :cond_0
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v2

    invoke-virtual {v0, v2, v4}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 327
    :goto_0
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    .line 328
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v11

    mul-int v12, v10, v11

    .line 329
    new-array v13, v12, [I

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v2, v0

    move-object v3, v13

    move v5, v10

    move v8, v10

    move v9, v11

    .line 330
    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 333
    invoke-static/range {p1 .. p1}, Lcom/igrs/common/BlurUtil;->createGaussianKernel(I)[F

    move-result-object v2

    .line 334
    array-length v3, v2

    .line 337
    new-array v3, v12, [I

    move v5, v4

    :goto_1
    if-ge v5, v11, :cond_3

    move v8, v4

    :goto_2
    if-ge v8, v10, :cond_2

    neg-int v9, v1

    const/4 v12, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    :goto_3
    if-gt v9, v1, :cond_1

    add-int v7, v8, v9

    .line 344
    invoke-static {v7, v4}, Ljava/lang/Math;->max(II)I

    move-result v7

    add-int/lit8 v6, v10, -0x1

    invoke-static {v7, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    mul-int v7, v5, v10

    add-int/2addr v7, v6

    .line 345
    aget v6, v13, v7

    add-int v7, v9, v1

    .line 346
    aget v7, v2, v7

    .line 348
    invoke-static {v6}, Landroid/graphics/Color;->red(I)I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v7

    add-float/2addr v12, v4

    .line 349
    invoke-static {v6}, Landroid/graphics/Color;->green(I)I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v7

    add-float/2addr v15, v4

    .line 350
    invoke-static {v6}, Landroid/graphics/Color;->blue(I)I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v7

    add-float v16, v16, v4

    add-float/2addr v14, v7

    add-int/lit8 v9, v9, 0x1

    const/4 v4, 0x0

    goto :goto_3

    :cond_1
    div-float/2addr v12, v14

    float-to-int v4, v12

    const/4 v6, 0x0

    .line 354
    invoke-static {v6, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    const/16 v7, 0xff

    invoke-static {v7, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    div-float/2addr v15, v14

    float-to-int v9, v15

    .line 355
    invoke-static {v6, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    invoke-static {v7, v9}, Ljava/lang/Math;->min(II)I

    move-result v9

    div-float v12, v16, v14

    float-to-int v12, v12

    .line 356
    invoke-static {v6, v12}, Ljava/lang/Math;->max(II)I

    move-result v12

    invoke-static {v7, v12}, Ljava/lang/Math;->min(II)I

    move-result v6

    mul-int v7, v5, v10

    add-int/2addr v7, v8

    .line 358
    invoke-static {v4, v9, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    aput v4, v3, v7

    add-int/lit8 v8, v8, 0x1

    const/4 v4, 0x0

    goto :goto_2

    :cond_2
    add-int/lit8 v5, v5, 0x1

    const/4 v4, 0x0

    goto :goto_1

    :cond_3
    const/4 v6, 0x0

    :goto_4
    if-ge v6, v10, :cond_6

    const/4 v4, 0x0

    :goto_5
    if-ge v4, v11, :cond_5

    neg-int v5, v1

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v12, 0x0

    :goto_6
    if-gt v5, v1, :cond_4

    add-int v14, v4, v5

    const/4 v15, 0x0

    .line 369
    invoke-static {v14, v15}, Ljava/lang/Math;->max(II)I

    move-result v14

    add-int/lit8 v15, v11, -0x1

    invoke-static {v14, v15}, Ljava/lang/Math;->min(II)I

    move-result v14

    mul-int/2addr v14, v10

    add-int/2addr v14, v6

    .line 370
    aget v14, v3, v14

    add-int v15, v5, v1

    .line 371
    aget v15, v2, v15

    .line 373
    invoke-static {v14}, Landroid/graphics/Color;->red(I)I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v15

    add-float/2addr v7, v1

    .line 374
    invoke-static {v14}, Landroid/graphics/Color;->green(I)I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v15

    add-float/2addr v9, v1

    .line 375
    invoke-static {v14}, Landroid/graphics/Color;->blue(I)I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v15

    add-float/2addr v12, v1

    add-float/2addr v8, v15

    add-int/lit8 v5, v5, 0x1

    move/from16 v1, p1

    goto :goto_6

    :cond_4
    div-float/2addr v7, v8

    float-to-int v1, v7

    const/4 v5, 0x0

    .line 379
    invoke-static {v5, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    const/16 v7, 0xff

    invoke-static {v7, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    div-float/2addr v9, v8

    float-to-int v9, v9

    .line 380
    invoke-static {v5, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    invoke-static {v7, v9}, Ljava/lang/Math;->min(II)I

    move-result v9

    div-float/2addr v12, v8

    float-to-int v8, v12

    .line 381
    invoke-static {v5, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v8

    mul-int v12, v4, v10

    add-int/2addr v12, v6

    .line 383
    invoke-static {v1, v9, v8}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    aput v1, v13, v12

    add-int/lit8 v4, v4, 0x1

    move/from16 v1, p1

    goto :goto_5

    :cond_5
    const/4 v5, 0x0

    const/16 v7, 0xff

    add-int/lit8 v6, v6, 0x1

    move/from16 v1, p1

    goto :goto_4

    :cond_6
    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, v0

    move-object v2, v13

    move v4, v10

    move v7, v10

    move v8, v11

    .line 388
    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 390
    invoke-static {v0}, Lcom/igrs/common/BlurUtil;->addDithering(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method public static highQualityBlur(Landroid/content/Context;Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;
    .locals 3

    .line 422
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v0

    sget-object v1, Landroid/graphics/Bitmap$Config;->HARDWARE:Landroid/graphics/Bitmap$Config;

    const/4 v2, 0x1

    if-ne v0, v1, :cond_0

    .line 423
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    goto :goto_0

    .line 425
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v0

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 431
    :goto_0
    :try_start_0
    invoke-static {p0, p1, p2}, Lcom/igrs/common/BlurUtil;->renderScriptBlur(Landroid/content/Context;Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 438
    :catch_0
    invoke-static {p1, p2, v2}, Lcom/igrs/common/BlurUtil;->doBlur(Landroid/graphics/Bitmap;IZ)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 441
    invoke-static {p0}, Lcom/igrs/common/BlurUtil;->addDithering(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static renderScriptBlur(Landroid/content/Context;Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;
    .locals 3

    .line 260
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v0

    sget-object v1, Landroid/graphics/Bitmap$Config;->HARDWARE:Landroid/graphics/Bitmap$Config;

    const/4 v2, 0x1

    if-ne v0, v1, :cond_0

    .line 261
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    goto :goto_0

    .line 263
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v0

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 266
    :goto_0
    invoke-static {p0}, Landroid/renderscript/RenderScript;->create(Landroid/content/Context;)Landroid/renderscript/RenderScript;

    move-result-object p0

    .line 267
    invoke-static {p0, p1}, Landroid/renderscript/Allocation;->createFromBitmap(Landroid/renderscript/RenderScript;Landroid/graphics/Bitmap;)Landroid/renderscript/Allocation;

    move-result-object v0

    .line 268
    invoke-virtual {v0}, Landroid/renderscript/Allocation;->getType()Landroid/renderscript/Type;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/renderscript/Allocation;->createTyped(Landroid/renderscript/RenderScript;Landroid/renderscript/Type;)Landroid/renderscript/Allocation;

    move-result-object v1

    .line 270
    invoke-static {p0}, Landroid/renderscript/Element;->U8_4(Landroid/renderscript/RenderScript;)Landroid/renderscript/Element;

    move-result-object v2

    invoke-static {p0, v2}, Landroid/renderscript/ScriptIntrinsicBlur;->create(Landroid/renderscript/RenderScript;Landroid/renderscript/Element;)Landroid/renderscript/ScriptIntrinsicBlur;

    move-result-object v2

    int-to-float p2, p2

    .line 271
    invoke-virtual {v2, p2}, Landroid/renderscript/ScriptIntrinsicBlur;->setRadius(F)V

    .line 272
    invoke-virtual {v2, v0}, Landroid/renderscript/ScriptIntrinsicBlur;->setInput(Landroid/renderscript/Allocation;)V

    .line 273
    invoke-virtual {v2, v1}, Landroid/renderscript/ScriptIntrinsicBlur;->forEach(Landroid/renderscript/Allocation;)V

    .line 275
    invoke-virtual {v1, p1}, Landroid/renderscript/Allocation;->copyTo(Landroid/graphics/Bitmap;)V

    .line 278
    invoke-virtual {p0}, Landroid/renderscript/RenderScript;->destroy()V

    .line 279
    invoke-virtual {v0}, Landroid/renderscript/Allocation;->destroy()V

    .line 280
    invoke-virtual {v1}, Landroid/renderscript/Allocation;->destroy()V

    .line 281
    invoke-virtual {v2}, Landroid/renderscript/ScriptIntrinsicBlur;->destroy()V

    return-object p1
.end method
