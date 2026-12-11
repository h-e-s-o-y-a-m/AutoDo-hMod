.class public final Lcom/igrs/common/AppManager$Companion;
.super Ljava/lang/Object;
.source "AppManager.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/common/AppManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0007\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0006\u0010\n\u001a\u00020\u0004R&\u0010\u0003\u001a\u0004\u0018\u00010\u00048F@\u0006X\u0087\u000e\u00a2\u0006\u0014\n\u0000\u0012\u0004\u0008\u0005\u0010\u0002\u001a\u0004\u0008\u0006\u0010\u0007\"\u0004\u0008\u0008\u0010\t\u00a8\u0006\u000b"
    }
    d2 = {
        "Lcom/igrs/common/AppManager$Companion;",
        "",
        "()V",
        "instance",
        "Lcom/igrs/common/AppManager;",
        "getInstance$annotations",
        "getInstance",
        "()Lcom/igrs/common/AppManager;",
        "setInstance",
        "(Lcom/igrs/common/AppManager;)V",
        "get",
        "common-util-lib_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/igrs/common/AppManager$Companion;-><init>()V

    return-void
.end method

.method public static synthetic getInstance$annotations()V
    .locals 0
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    return-void
.end method


# virtual methods
.method public final get()Lcom/igrs/common/AppManager;
    .locals 1

    .line 27
    invoke-virtual {p0}, Lcom/igrs/common/AppManager$Companion;->getInstance()Lcom/igrs/common/AppManager;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    return-object v0
.end method

.method public final getInstance()Lcom/igrs/common/AppManager;
    .locals 2

    .line 20
    invoke-static {}, Lcom/igrs/common/AppManager;->access$getInstance$cp()Lcom/igrs/common/AppManager;

    move-result-object v0

    if-nez v0, :cond_0

    .line 21
    new-instance v0, Lcom/igrs/common/AppManager;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/igrs/common/AppManager;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-static {v0}, Lcom/igrs/common/AppManager;->access$setInstance$cp(Lcom/igrs/common/AppManager;)V

    .line 23
    :cond_0
    invoke-static {}, Lcom/igrs/common/AppManager;->access$getInstance$cp()Lcom/igrs/common/AppManager;

    move-result-object v0

    return-object v0
.end method

.method public final setInstance(Lcom/igrs/common/AppManager;)V
    .locals 0

    .line 18
    invoke-static {p1}, Lcom/igrs/common/AppManager;->access$setInstance$cp(Lcom/igrs/common/AppManager;)V

    return-void
.end method
