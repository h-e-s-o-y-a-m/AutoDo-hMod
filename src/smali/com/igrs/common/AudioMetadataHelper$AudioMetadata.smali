.class public Lcom/igrs/common/AudioMetadataHelper$AudioMetadata;
.super Ljava/lang/Object;
.source "AudioMetadataHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/igrs/common/AudioMetadataHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AudioMetadata"
.end annotation


# instance fields
.field public album:Ljava/lang/String;

.field public albumArt:Landroid/graphics/Bitmap;

.field public artist:Ljava/lang/String;

.field public filePath:Ljava/lang/String;

.field public title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;Ljava/lang/String;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    iput-object p1, p0, Lcom/igrs/common/AudioMetadataHelper$AudioMetadata;->title:Ljava/lang/String;

    .line 59
    iput-object p2, p0, Lcom/igrs/common/AudioMetadataHelper$AudioMetadata;->artist:Ljava/lang/String;

    .line 60
    iput-object p3, p0, Lcom/igrs/common/AudioMetadataHelper$AudioMetadata;->album:Ljava/lang/String;

    .line 61
    iput-object p4, p0, Lcom/igrs/common/AudioMetadataHelper$AudioMetadata;->albumArt:Landroid/graphics/Bitmap;

    .line 62
    iput-object p5, p0, Lcom/igrs/common/AudioMetadataHelper$AudioMetadata;->filePath:Ljava/lang/String;

    return-void
.end method
