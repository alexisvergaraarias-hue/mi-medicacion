.class Lcom/alex/mimedicacion/Chrome$1;
.super Ljava/lang/Object;
.source "Chrome.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/alex/mimedicacion/Chrome;->onPermissionRequest(Landroid/webkit/PermissionRequest;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/alex/mimedicacion/Chrome;

.field final synthetic val$r:Landroid/webkit/PermissionRequest;


# direct methods
.method constructor <init>(Lcom/alex/mimedicacion/Chrome;Landroid/webkit/PermissionRequest;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 6
    iput-object p1, p0, Lcom/alex/mimedicacion/Chrome$1;->this$0:Lcom/alex/mimedicacion/Chrome;

    iput-object p2, p0, Lcom/alex/mimedicacion/Chrome$1;->val$r:Landroid/webkit/PermissionRequest;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .prologue
    const/4 v1, 0x1

    const/4 v3, 0x0

    .line 7
    iget-object v0, p0, Lcom/alex/mimedicacion/Chrome$1;->val$r:Landroid/webkit/PermissionRequest;

    invoke-virtual {v0}, Landroid/webkit/PermissionRequest;->getResources()[Ljava/lang/String;

    move-result-object v4

    array-length v5, v4

    move v2, v3

    move v0, v3

    :goto_0
    if-ge v2, v5, :cond_1

    aget-object v6, v4, v2

    const-string v7, "android.webkit.resource.VIDEO_CAPTURE"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    move v0, v1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 8
    :cond_1
    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/alex/mimedicacion/Chrome$1;->val$r:Landroid/webkit/PermissionRequest;

    invoke-virtual {v0}, Landroid/webkit/PermissionRequest;->deny()V

    .line 10
    :goto_1
    return-void

    .line 9
    :cond_2
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    if-lt v0, v2, :cond_3

    iget-object v0, p0, Lcom/alex/mimedicacion/Chrome$1;->this$0:Lcom/alex/mimedicacion/Chrome;

    iget-object v0, v0, Lcom/alex/mimedicacion/Chrome;->act:Lcom/alex/mimedicacion/MainActivity;

    const-string v2, "android.permission.CAMERA"

    invoke-virtual {v0, v2}, Lcom/alex/mimedicacion/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_4

    :cond_3
    iget-object v0, p0, Lcom/alex/mimedicacion/Chrome$1;->val$r:Landroid/webkit/PermissionRequest;

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "android.webkit.resource.VIDEO_CAPTURE"

    aput-object v2, v1, v3

    invoke-virtual {v0, v1}, Landroid/webkit/PermissionRequest;->grant([Ljava/lang/String;)V

    goto :goto_1

    .line 10
    :cond_4
    iget-object v0, p0, Lcom/alex/mimedicacion/Chrome$1;->this$0:Lcom/alex/mimedicacion/Chrome;

    iget-object v0, v0, Lcom/alex/mimedicacion/Chrome;->act:Lcom/alex/mimedicacion/MainActivity;

    iget-object v2, p0, Lcom/alex/mimedicacion/Chrome$1;->val$r:Landroid/webkit/PermissionRequest;

    iput-object v2, v0, Lcom/alex/mimedicacion/MainActivity;->permReq:Landroid/webkit/PermissionRequest;

    iget-object v0, p0, Lcom/alex/mimedicacion/Chrome$1;->this$0:Lcom/alex/mimedicacion/Chrome;

    iget-object v0, v0, Lcom/alex/mimedicacion/Chrome;->act:Lcom/alex/mimedicacion/MainActivity;

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "android.permission.CAMERA"

    aput-object v2, v1, v3

    const/4 v2, 0x7

    invoke-virtual {v0, v1, v2}, Lcom/alex/mimedicacion/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    goto :goto_1
.end method
