.class Lcom/igrs/dialog/SetPwdDialog$1;
.super Ljava/lang/Object;
.source "SetPwdDialog.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/igrs/dialog/SetPwdDialog;->initView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/igrs/dialog/SetPwdDialog;

.field final synthetic val$edt_pwd:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/igrs/dialog/SetPwdDialog;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 80
    iput-object p1, p0, Lcom/igrs/dialog/SetPwdDialog$1;->this$0:Lcom/igrs/dialog/SetPwdDialog;

    iput-object p2, p0, Lcom/igrs/dialog/SetPwdDialog$1;->val$edt_pwd:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 1

    .line 94
    iget-object v0, p0, Lcom/igrs/dialog/SetPwdDialog$1;->val$edt_pwd:Landroid/widget/EditText;

    invoke-interface {p1}, Landroid/text/Editable;->length()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setSelection(I)V

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method
