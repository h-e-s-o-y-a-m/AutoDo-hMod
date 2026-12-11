.class public final Lcom/igrs/freelink/R$styleable;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/freelink/R;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "styleable"
.end annotation


# static fields
.field public static final CustomMediumTextView:[I

.field public static final CustomMediumTextView_textViewMedium:I = 0x0

.field public static final FullscreenAttrs:[I

.field public static final FullscreenAttrs_fullscreenBackgroundColor:I = 0x0

.field public static final FullscreenAttrs_fullscreenTextColor:I = 0x1


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [I

    const/4 v1, 0x0

    const v2, 0x7f030421

    aput v2, v0, v1

    sput-object v0, Lcom/igrs/freelink/R$styleable;->CustomMediumTextView:[I

    const/4 v0, 0x2

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/igrs/freelink/R$styleable;->FullscreenAttrs:[I

    return-void

    :array_0
    .array-data 4
        0x7f0301f1
        0x7f0301f2
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
