.class public Lcom/igrs/igrsota/entity/CheckParams;
.super Ljava/lang/Object;
.source "CheckParams.java"


# instance fields
.field private final autoInstall:Z

.field private final packageName:Ljava/lang/String;

.field private final versionCode:I

.field private final versionName:Ljava/lang/String;


# direct methods
.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 17
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/igrs/igrsota/entity/CheckParams;-><init>(ILjava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    iput p1, p0, Lcom/igrs/igrsota/entity/CheckParams;->versionCode:I

    .line 11
    iput-object p2, p0, Lcom/igrs/igrsota/entity/CheckParams;->versionName:Ljava/lang/String;

    .line 12
    iput-object p3, p0, Lcom/igrs/igrsota/entity/CheckParams;->packageName:Ljava/lang/String;

    .line 13
    iput-boolean p4, p0, Lcom/igrs/igrsota/entity/CheckParams;->autoInstall:Z

    return-void
.end method


# virtual methods
.method public getPackageName()Ljava/lang/String;
    .locals 1

    .line 29
    iget-object v0, p0, Lcom/igrs/igrsota/entity/CheckParams;->packageName:Ljava/lang/String;

    return-object v0
.end method

.method public getVersionCode()I
    .locals 1

    .line 21
    iget v0, p0, Lcom/igrs/igrsota/entity/CheckParams;->versionCode:I

    return v0
.end method

.method public getVersionName()Ljava/lang/String;
    .locals 1

    .line 25
    iget-object v0, p0, Lcom/igrs/igrsota/entity/CheckParams;->versionName:Ljava/lang/String;

    return-object v0
.end method

.method public isAutoInstall()Z
    .locals 1

    .line 33
    iget-boolean v0, p0, Lcom/igrs/igrsota/entity/CheckParams;->autoInstall:Z

    return v0
.end method
