.class public Lcom/igrs/freelink/event/SwitchApp;
.super Ljava/lang/Object;
.source "SwitchApp.java"


# instance fields
.field private isForeground:Z


# direct methods
.method public constructor <init>(Z)V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    iput-boolean p1, p0, Lcom/igrs/freelink/event/SwitchApp;->isForeground:Z

    return-void
.end method


# virtual methods
.method public isForeground()Z
    .locals 1

    .line 5
    iget-boolean v0, p0, Lcom/igrs/freelink/event/SwitchApp;->isForeground:Z

    return v0
.end method
