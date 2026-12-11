.class Lcom/igrs/freelink/util/TTS_player$1;
.super Ljava/lang/Object;
.source "TTS_player.java"

# interfaces
.implements Landroid/media/SoundPool$OnLoadCompleteListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/freelink/util/TTS_player;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/freelink/util/TTS_player;


# direct methods
.method constructor <init>(Lcom/igrs/freelink/util/TTS_player;)V
    .locals 0

    .line 72
    iput-object p1, p0, Lcom/igrs/freelink/util/TTS_player$1;->this$0:Lcom/igrs/freelink/util/TTS_player;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLoadComplete(Landroid/media/SoundPool;II)V
    .locals 0

    .line 75
    iget-object p1, p0, Lcom/igrs/freelink/util/TTS_player$1;->this$0:Lcom/igrs/freelink/util/TTS_player;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/igrs/freelink/util/TTS_player;->stop(I)V

    return-void
.end method
