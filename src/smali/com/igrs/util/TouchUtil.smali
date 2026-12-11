.class public Lcom/igrs/util/TouchUtil;
.super Ljava/lang/Object;
.source "TouchUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/igrs/util/TouchUtil$EncoderSetCallBack;
    }
.end annotation


# static fields
.field static hasDown:Z = false

.field private static instance:Lcom/igrs/util/TouchUtil; = null

.field public static final key_bit:I = -0x67

.field public static final key_fps:I = -0x66

.field public static final key_pause:I = -0x64

.field public static final key_resume:I = -0x65


# instance fields
.field private height:I

.field private height_scale:F

.field lastDown:J

.field private mContext:Landroid/content/Context;

.field private oldMovex:I

.field private oldMovey:I

.field private width:I

.field private width_scale:F


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 47
    iput v0, p0, Lcom/igrs/util/TouchUtil;->width_scale:F

    .line 48
    iput v0, p0, Lcom/igrs/util/TouchUtil;->height_scale:F

    const/16 v0, 0x780

    .line 49
    iput v0, p0, Lcom/igrs/util/TouchUtil;->width:I

    const/16 v0, 0x438

    .line 50
    iput v0, p0, Lcom/igrs/util/TouchUtil;->height:I

    const/4 v0, 0x0

    .line 138
    iput v0, p0, Lcom/igrs/util/TouchUtil;->oldMovex:I

    .line 139
    iput v0, p0, Lcom/igrs/util/TouchUtil;->oldMovey:I

    const-wide/16 v0, 0x0

    .line 142
    iput-wide v0, p0, Lcom/igrs/util/TouchUtil;->lastDown:J

    .line 31
    invoke-static {}, Lcom/igrs/common/AppConfigure;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/igrs/util/TouchUtil;->mContext:Landroid/content/Context;

    return-void
.end method

.method public static getInstance()Lcom/igrs/util/TouchUtil;
    .locals 2

    .line 35
    sget-object v0, Lcom/igrs/util/TouchUtil;->instance:Lcom/igrs/util/TouchUtil;

    if-nez v0, :cond_1

    .line 36
    const-class v0, Lcom/igrs/util/TouchUtil;

    monitor-enter v0

    .line 37
    :try_start_0
    sget-object v1, Lcom/igrs/util/TouchUtil;->instance:Lcom/igrs/util/TouchUtil;

    if-nez v1, :cond_0

    .line 38
    new-instance v1, Lcom/igrs/util/TouchUtil;

    invoke-direct {v1}, Lcom/igrs/util/TouchUtil;-><init>()V

    sput-object v1, Lcom/igrs/util/TouchUtil;->instance:Lcom/igrs/util/TouchUtil;

    .line 40
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 42
    :cond_1
    :goto_0
    sget-object v0, Lcom/igrs/util/TouchUtil;->instance:Lcom/igrs/util/TouchUtil;

    return-object v0
.end method


# virtual methods
.method public declared-synchronized doMotionEvent(Ljava/lang/String;Ljava/nio/ByteBuffer;)I
    .locals 24

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const-string v2, "AcsInput  a:"

    const-string v3, "SDKService doMotionEvent->------action:"

    const-string v4, "SDKService doMotionEvent->------action:"

    monitor-enter p0

    .line 148
    :try_start_0
    invoke-virtual/range {p2 .. p2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v5

    .line 149
    invoke-virtual/range {p2 .. p2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v15
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v6, -0x64

    const/4 v14, 0x0

    if-ne v15, v6, :cond_0

    .line 154
    monitor-exit p0

    return v14

    :cond_0
    const/16 v6, -0x65

    const/4 v7, 0x1

    if-ne v15, v6, :cond_1

    .line 157
    monitor-exit p0

    return v7

    .line 160
    :cond_1
    :try_start_1
    invoke-virtual/range {p2 .. p2}, Ljava/nio/ByteBuffer;->getInt()I

    .line 161
    invoke-virtual/range {p2 .. p2}, Ljava/nio/ByteBuffer;->getInt()I

    .line 163
    invoke-virtual/range {p2 .. p2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v13

    .line 164
    invoke-virtual/range {p2 .. p2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v12

    const/4 v6, 0x2

    if-ne v15, v7, :cond_2

    .line 168
    sput-boolean v14, Lcom/igrs/util/TouchUtil;->hasDown:Z

    goto :goto_0

    :cond_2
    if-ne v15, v6, :cond_4

    .line 170
    iget v8, v1, Lcom/igrs/util/TouchUtil;->oldMovex:I

    if-ne v8, v13, :cond_3

    iget v8, v1, Lcom/igrs/util/TouchUtil;->oldMovey:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ne v8, v12, :cond_3

    .line 171
    monitor-exit p0

    return v14

    .line 173
    :cond_3
    :try_start_2
    iput v13, v1, Lcom/igrs/util/TouchUtil;->oldMovex:I

    .line 174
    iput v12, v1, Lcom/igrs/util/TouchUtil;->oldMovey:I

    :cond_4
    :goto_0
    const-string v8, "fps"

    .line 179
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " AcsInput action:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " width_scale:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget v10, v1, Lcom/igrs/util/TouchUtil;->width_scale:F

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " height_scale:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget v10, v1, Lcom/igrs/util/TouchUtil;->height_scale:F

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " ox:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " oy:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lcom/igrs/common/L;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-ltz v13, :cond_c

    .line 180
    iget v8, v1, Lcom/igrs/util/TouchUtil;->width:I

    if-gt v13, v8, :cond_c

    if-ltz v12, :cond_c

    iget v8, v1, Lcom/igrs/util/TouchUtil;->height:I

    if-le v12, v8, :cond_5

    goto/16 :goto_2

    :cond_5
    if-ne v15, v7, :cond_6

    .line 186
    sput-boolean v14, Lcom/igrs/util/TouchUtil;->hasDown:Z

    .line 187
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " time:"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " dif:"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    iget-wide v5, v1, Lcom/igrs/util/TouchUtil;->lastDown:J

    sub-long/2addr v3, v5

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :cond_6
    const/4 v4, 0x5

    if-ne v15, v4, :cond_7

    .line 189
    monitor-exit p0

    return v14

    :cond_7
    const/4 v4, 0x4

    if-ne v15, v4, :cond_8

    :try_start_3
    const-string v0, "input keyevent 4"

    .line 194
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 197
    :catch_0
    monitor-exit p0

    return v14

    :cond_8
    if-nez v15, :cond_9

    .line 199
    :try_start_4
    sput-boolean v7, Lcom/igrs/util/TouchUtil;->hasDown:Z

    .line 200
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    iput-wide v8, v1, Lcom/igrs/util/TouchUtil;->lastDown:J

    .line 201
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " time:"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    goto :goto_1

    :cond_9
    if-ne v15, v6, :cond_b

    .line 203
    sget-boolean v0, Lcom/igrs/util/TouchUtil;->hasDown:Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-nez v0, :cond_a

    .line 204
    monitor-exit p0

    return v14

    :cond_a
    :goto_1
    :try_start_5
    new-array v0, v7, [Landroid/view/MotionEvent$PointerProperties;

    new-array v3, v7, [Landroid/view/MotionEvent$PointerCoords;

    .line 212
    new-instance v4, Landroid/view/MotionEvent$PointerProperties;

    invoke-direct {v4}, Landroid/view/MotionEvent$PointerProperties;-><init>()V

    aput-object v4, v0, v14

    .line 213
    iput v14, v4, Landroid/view/MotionEvent$PointerProperties;->id:I

    aget-object v4, v0, v14

    .line 214
    iput v7, v4, Landroid/view/MotionEvent$PointerProperties;->toolType:I

    .line 215
    new-instance v4, Landroid/view/MotionEvent$PointerCoords;

    invoke-direct {v4}, Landroid/view/MotionEvent$PointerCoords;-><init>()V

    aput-object v4, v3, v14

    int-to-float v5, v13

    .line 216
    iget v6, v1, Lcom/igrs/util/TouchUtil;->width_scale:F

    mul-float/2addr v5, v6

    iput v5, v4, Landroid/view/MotionEvent$PointerCoords;->x:F

    aget-object v4, v3, v14

    int-to-float v5, v12

    .line 217
    iget v6, v1, Lcom/igrs/util/TouchUtil;->height_scale:F

    mul-float/2addr v5, v6

    iput v5, v4, Landroid/view/MotionEvent$PointerCoords;->y:F

    .line 219
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    const/4 v11, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/high16 v16, 0x3f800000    # 1.0f

    const/high16 v17, 0x3f800000    # 1.0f

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x1002

    const/16 v21, 0x0

    move-wide v6, v8

    move v10, v15

    move/from16 v22, v12

    move-object v12, v0

    move v0, v13

    move-object v13, v3

    move/from16 v23, v14

    move v14, v4

    move v4, v15

    move v15, v5

    .line 220
    invoke-static/range {v6 .. v21}, Landroid/view/MotionEvent;->obtain(JJII[Landroid/view/MotionEvent$PointerProperties;[Landroid/view/MotionEvent$PointerCoords;IIFFIIII)Landroid/view/MotionEvent;

    move-result-object v5

    .line 221
    invoke-virtual {v1, v5}, Lcom/igrs/util/TouchUtil;->invokeInjectInputEvent(Landroid/view/InputEvent;)V

    .line 222
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " ws:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v4, v1, Lcom/igrs/util/TouchUtil;->width_scale:F

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " hs:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v4, v1, Lcom/igrs/util/TouchUtil;->height_scale:F

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " ox:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " oy:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v2, v22

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " x = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget-object v2, v3, v23

    iget v2, v2, Landroid/view/MotionEvent$PointerCoords;->x:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " y:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget-object v2, v3, v23

    iget v2, v2, Landroid/view/MotionEvent$PointerCoords;->y:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->d(Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 223
    monitor-exit p0

    return v23

    :cond_b
    move v2, v12

    move v3, v13

    move/from16 v23, v14

    move v4, v15

    .line 207
    :try_start_6
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " AcsInput action:"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " width_scale:"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v4, v1, Lcom/igrs/util/TouchUtil;->width_scale:F

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " height_scale:"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v4, v1, Lcom/igrs/util/TouchUtil;->height_scale:F

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " ox:"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " oy:"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " =======unknow action=================return \n\n\n\n error "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 208
    monitor-exit p0

    return v23

    :cond_c
    :goto_2
    move v2, v12

    move v3, v13

    move/from16 v23, v14

    move v4, v15

    .line 182
    :try_start_7
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " AcsInput action:"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " width_scale:"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v4, v1, Lcom/igrs/util/TouchUtil;->width_scale:F

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " height_scale:"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v4, v1, Lcom/igrs/util/TouchUtil;->height_scale:F

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " ox:"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " oy:"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " ========================return \n\n\n\n error "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 183
    monitor-exit p0

    return v23

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public init(IILcom/igrs/util/TouchUtil$EncoderSetCallBack;)Lcom/igrs/util/TouchUtil;
    .locals 0

    .line 53
    iput p1, p0, Lcom/igrs/util/TouchUtil;->width:I

    .line 54
    iput p2, p0, Lcom/igrs/util/TouchUtil;->height:I

    return-object p0
.end method

.method public invokeInjectInputEvent(Landroid/view/InputEvent;)V
    .locals 6

    .line 228
    :try_start_0
    iget-object v0, p0, Lcom/igrs/util/TouchUtil;->mContext:Landroid/content/Context;

    const-string v1, "input"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/input/InputManager;

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/Class;

    .line 230
    const-class v3, Landroid/view/InputEvent;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 231
    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x1

    aput-object v3, v2, v5

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v4

    .line 235
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v1, v5

    .line 237
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string v3, "injectInputEvent"

    invoke-virtual {p1, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 238
    invoke-virtual {p1, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 240
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "----e:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    .line 241
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public reSize(FF)Lcom/igrs/util/TouchUtil;
    .locals 0

    .line 80
    iput p1, p0, Lcom/igrs/util/TouchUtil;->width_scale:F

    .line 81
    iput p2, p0, Lcom/igrs/util/TouchUtil;->height_scale:F

    return-object p0
.end method

.method public sendKeEvent(Ljava/lang/String;II)V
    .locals 2

    const/16 p1, 0x64

    .line 102
    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 103
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 104
    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 105
    invoke-virtual {p1, p3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 106
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "TouchUtil sendKeEvent-----action:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " key:"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 107
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 108
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->limit()I

    move-result p2

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result p3

    sub-int/2addr p2, p3

    .line 109
    new-array p3, p2, [B

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p2, :cond_0

    .line 111
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    aput-byte v1, p3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public sendMotionEvent(Ljava/lang/String;IFF)V
    .locals 2

    const/16 p1, 0x3e8

    .line 117
    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    const/4 v0, 0x0

    .line 118
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 119
    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    const/4 v1, 0x1

    .line 120
    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 121
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 122
    iget v1, p0, Lcom/igrs/util/TouchUtil;->width_scale:F

    mul-float/2addr p3, v1

    float-to-int p3, p3

    invoke-virtual {p1, p3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 123
    iget p3, p0, Lcom/igrs/util/TouchUtil;->height_scale:F

    mul-float/2addr p4, p3

    float-to-int p3, p4

    invoke-virtual {p1, p3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 124
    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "TransNodeActivity sendMotionEvent----- action:"

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " width_scale:"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget p3, p0, Lcom/igrs/util/TouchUtil;->width_scale:F

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " height_scale:"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget p3, p0, Lcom/igrs/util/TouchUtil;->height_scale:F

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/igrs/common/L;->i(Ljava/lang/String;)V

    .line 125
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 126
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->limit()I

    move-result p2

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result p3

    sub-int/2addr p2, p3

    .line 127
    new-array p3, p2, [B

    :goto_0
    if-ge v0, p2, :cond_0

    .line 129
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result p4

    aput-byte p4, p3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setPause(Ljava/lang/String;Z)Z
    .locals 2

    if-eqz p2, :cond_0

    const/16 v0, -0x64

    goto :goto_0

    :cond_0
    const/16 v0, -0x65

    :goto_0
    const/4 v1, 0x0

    .line 95
    invoke-virtual {p0, p1, v0, v1, v1}, Lcom/igrs/util/TouchUtil;->sendMotionEvent(Ljava/lang/String;IFF)V

    .line 96
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "TouchUtil setPause-->isPause:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " time:"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/igrs/common/L;->e(Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method
