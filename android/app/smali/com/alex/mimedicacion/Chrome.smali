.class public Lcom/alex/mimedicacion/Chrome;
.super Landroid/webkit/WebChromeClient;
.source "Chrome.java"


# instance fields
.field act:Lcom/alex/mimedicacion/MainActivity;


# direct methods
.method public constructor <init>(Lcom/alex/mimedicacion/MainActivity;)V
    .locals 0

    .prologue
    .line 4
    invoke-direct {p0}, Landroid/webkit/WebChromeClient;-><init>()V

    iput-object p1, p0, Lcom/alex/mimedicacion/Chrome;->act:Lcom/alex/mimedicacion/MainActivity;

    return-void
.end method


# virtual methods
.method public onPermissionRequest(Landroid/webkit/PermissionRequest;)V
    .locals 2

    .prologue
    .line 6
    iget-object v0, p0, Lcom/alex/mimedicacion/Chrome;->act:Lcom/alex/mimedicacion/MainActivity;

    new-instance v1, Lcom/alex/mimedicacion/Chrome$1;

    invoke-direct {v1, p0, p1}, Lcom/alex/mimedicacion/Chrome$1;-><init>(Lcom/alex/mimedicacion/Chrome;Landroid/webkit/PermissionRequest;)V

    invoke-virtual {v0, v1}, Lcom/alex/mimedicacion/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 11
    return-void
.end method

.method public onShowFileChooser(Landroid/webkit/WebView;Landroid/webkit/ValueCallback;Landroid/webkit/WebChromeClient$FileChooserParams;)Z
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/webkit/WebView;",
            "Landroid/webkit/ValueCallback",
            "<[",
            "Landroid/net/Uri;",
            ">;",
            "Landroid/webkit/WebChromeClient$FileChooserParams;",
            ")Z"
        }
    .end annotation

    .prologue
    const/4 v0, 0x1

    const/4 v2, 0x0

    .line 13
    invoke-virtual {p3}, Landroid/webkit/WebChromeClient$FileChooserParams;->getAcceptTypes()[Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    array-length v3, v1

    if-lez v3, :cond_1

    aget-object v3, v1, v2

    if-eqz v3, :cond_1

    aget-object v1, v1, v2

    const-string v3, "image"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    move v1, v0

    .line 14
    :goto_0
    if-eqz v1, :cond_2

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x17

    if-lt v1, v3, :cond_2

    iget-object v1, p0, Lcom/alex/mimedicacion/Chrome;->act:Lcom/alex/mimedicacion/MainActivity;

    const-string v3, "android.permission.CAMERA"

    invoke-virtual {v1, v3}, Lcom/alex/mimedicacion/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/alex/mimedicacion/Chrome;->act:Lcom/alex/mimedicacion/MainActivity;

    iget-boolean v1, v1, Lcom/alex/mimedicacion/MainActivity;->askedCam:Z

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/alex/mimedicacion/Chrome;->act:Lcom/alex/mimedicacion/MainActivity;

    iput-boolean v0, v1, Lcom/alex/mimedicacion/MainActivity;->askedCam:Z

    .line 15
    iget-object v1, p0, Lcom/alex/mimedicacion/Chrome;->act:Lcom/alex/mimedicacion/MainActivity;

    iget-object v1, v1, Lcom/alex/mimedicacion/MainActivity;->cb:Landroid/webkit/ValueCallback;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/alex/mimedicacion/Chrome;->act:Lcom/alex/mimedicacion/MainActivity;

    iget-object v1, v1, Lcom/alex/mimedicacion/MainActivity;->cb:Landroid/webkit/ValueCallback;

    const/4 v3, 0x0

    invoke-interface {v1, v3}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    :cond_0
    iget-object v1, p0, Lcom/alex/mimedicacion/Chrome;->act:Lcom/alex/mimedicacion/MainActivity;

    iput-object p2, v1, Lcom/alex/mimedicacion/MainActivity;->cb:Landroid/webkit/ValueCallback;

    .line 16
    iget-object v1, p0, Lcom/alex/mimedicacion/Chrome;->act:Lcom/alex/mimedicacion/MainActivity;

    new-instance v3, Lcom/alex/mimedicacion/Chrome$2;

    invoke-direct {v3, p0, p1, p3}, Lcom/alex/mimedicacion/Chrome$2;-><init>(Lcom/alex/mimedicacion/Chrome;Landroid/webkit/WebView;Landroid/webkit/WebChromeClient$FileChooserParams;)V

    iput-object v3, v1, Lcom/alex/mimedicacion/MainActivity;->chooserGo:Ljava/lang/Runnable;

    .line 17
    iget-object v1, p0, Lcom/alex/mimedicacion/Chrome;->act:Lcom/alex/mimedicacion/MainActivity;

    new-array v3, v0, [Ljava/lang/String;

    const-string v4, "android.permission.CAMERA"

    aput-object v4, v3, v2

    const/16 v2, 0x8

    invoke-virtual {v1, v3, v2}, Lcom/alex/mimedicacion/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    .line 18
    :goto_1
    return v0

    :cond_1
    move v1, v2

    .line 13
    goto :goto_0

    .line 18
    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/alex/mimedicacion/Chrome;->show(Landroid/webkit/WebView;Landroid/webkit/ValueCallback;Landroid/webkit/WebChromeClient$FileChooserParams;)Z

    move-result v0

    goto :goto_1
.end method

.method show(Landroid/webkit/WebView;Landroid/webkit/ValueCallback;Landroid/webkit/WebChromeClient$FileChooserParams;)Z
    .locals 11

    .prologue
    const/16 v10, 0x1d

    const/4 v1, 0x0

    const/4 v3, 0x0

    const/4 v2, 0x1

    .line 21
    iget-object v0, p0, Lcom/alex/mimedicacion/Chrome;->act:Lcom/alex/mimedicacion/MainActivity;

    iget-object v0, v0, Lcom/alex/mimedicacion/MainActivity;->cb:Landroid/webkit/ValueCallback;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/alex/mimedicacion/Chrome;->act:Lcom/alex/mimedicacion/MainActivity;

    iget-object v0, v0, Lcom/alex/mimedicacion/MainActivity;->cb:Landroid/webkit/ValueCallback;

    invoke-interface {v0, v1}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    :cond_0
    iget-object v0, p0, Lcom/alex/mimedicacion/Chrome;->act:Lcom/alex/mimedicacion/MainActivity;

    iput-object p2, v0, Lcom/alex/mimedicacion/MainActivity;->cb:Landroid/webkit/ValueCallback;

    .line 22
    invoke-virtual {p3}, Landroid/webkit/WebChromeClient$FileChooserParams;->getAcceptTypes()[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_6

    array-length v4, v0

    if-lez v4, :cond_6

    aget-object v4, v0, v3

    if-eqz v4, :cond_6

    aget-object v0, v0, v3

    :goto_0
    const-string v4, "image"

    invoke-virtual {v0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    .line 23
    new-instance v4, Landroid/content/Intent;

    const-string v6, "android.intent.action.GET_CONTENT"

    invoke-direct {v4, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v6, "android.intent.category.OPENABLE"

    invoke-virtual {v4, v6}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    if-eqz v5, :cond_7

    const-string v0, "image/*"

    :cond_1
    :goto_1
    invoke-virtual {v4, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 24
    invoke-virtual {p3}, Landroid/webkit/WebChromeClient$FileChooserParams;->getMode()I

    move-result v0

    if-ne v0, v2, :cond_2

    const-string v0, "android.intent.extra.ALLOW_MULTIPLE"

    invoke-virtual {v4, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 26
    :cond_2
    if-eqz v5, :cond_9

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x17

    if-lt v0, v5, :cond_3

    iget-object v0, p0, Lcom/alex/mimedicacion/Chrome;->act:Lcom/alex/mimedicacion/MainActivity;

    const-string v5, "android.permission.CAMERA"

    invoke-virtual {v0, v5}, Lcom/alex/mimedicacion/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_9

    :cond_3
    :try_start_0
    iget-object v0, p0, Lcom/alex/mimedicacion/Chrome;->act:Lcom/alex/mimedicacion/MainActivity;

    invoke-virtual {v0}, Lcom/alex/mimedicacion/MainActivity;->dropCam()V

    .line 27
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    const-string v5, "_display_name"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "mimed-"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-virtual {v6, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ".jpg"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "mime_type"

    const-string v6, "image/jpeg"

    invoke-virtual {v0, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 28
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v5, v10, :cond_4

    const-string v5, "relative_path"

    const-string v6, "Pictures/Mi medicacion"

    invoke-virtual {v0, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 29
    :cond_4
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v5, v10, :cond_5

    iget-object v5, p0, Lcom/alex/mimedicacion/Chrome;->act:Lcom/alex/mimedicacion/MainActivity;

    iget-object v6, p0, Lcom/alex/mimedicacion/Chrome;->act:Lcom/alex/mimedicacion/MainActivity;

    invoke-virtual {v6}, Lcom/alex/mimedicacion/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    sget-object v7, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v6, v7, v0}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v0

    iput-object v0, v5, Lcom/alex/mimedicacion/MainActivity;->camUri:Landroid/net/Uri;

    .line 30
    :cond_5
    iget-object v0, p0, Lcom/alex/mimedicacion/Chrome;->act:Lcom/alex/mimedicacion/MainActivity;

    iget-object v0, v0, Lcom/alex/mimedicacion/MainActivity;->camUri:Landroid/net/Uri;

    if-eqz v0, :cond_a

    new-instance v0, Landroid/content/Intent;

    const-string v5, "android.media.action.IMAGE_CAPTURE"

    invoke-direct {v0, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    const-string v5, "output"

    iget-object v6, p0, Lcom/alex/mimedicacion/Chrome;->act:Lcom/alex/mimedicacion/MainActivity;

    iget-object v6, v6, Lcom/alex/mimedicacion/MainActivity;->camUri:Landroid/net/Uri;

    invoke-virtual {v0, v5, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const/4 v5, 0x3

    invoke-virtual {v0, v5}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const-string v5, ""

    iget-object v6, p0, Lcom/alex/mimedicacion/Chrome;->act:Lcom/alex/mimedicacion/MainActivity;

    iget-object v6, v6, Lcom/alex/mimedicacion/MainActivity;->camUri:Landroid/net/Uri;

    invoke-static {v5, v6}, Landroid/content/ClipData;->newRawUri(Ljava/lang/CharSequence;Landroid/net/Uri;)Landroid/content/ClipData;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/content/Intent;->setClipData(Landroid/content/ClipData;)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_2

    :goto_2
    move-object v5, v0

    .line 32
    :goto_3
    if-eqz v5, :cond_9

    const-string v0, "Elige una foto o hazla con la c\u00e1mara"

    invoke-static {v4, v0}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v0

    const-string v4, "android.intent.extra.INITIAL_INTENTS"

    new-array v6, v2, [Landroid/content/Intent;

    aput-object v5, v6, v3

    invoke-virtual {v0, v4, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 33
    :goto_4
    :try_start_2
    iget-object v4, p0, Lcom/alex/mimedicacion/Chrome;->act:Lcom/alex/mimedicacion/MainActivity;

    const/4 v5, 0x1

    invoke-virtual {v4, v0, v5}, Lcom/alex/mimedicacion/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    move v0, v2

    :goto_5
    return v0

    .line 22
    :cond_6
    const-string v0, ""

    goto/16 :goto_0

    .line 23
    :cond_7
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_8

    const-string v6, ","

    invoke-virtual {v0, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_1

    :cond_8
    const-string v0, "*/*"

    goto/16 :goto_1

    .line 31
    :catch_0
    move-exception v0

    move-object v0, v1

    :goto_6
    iget-object v5, p0, Lcom/alex/mimedicacion/Chrome;->act:Lcom/alex/mimedicacion/MainActivity;

    iput-object v1, v5, Lcom/alex/mimedicacion/MainActivity;->camUri:Landroid/net/Uri;

    move-object v5, v0

    goto :goto_3

    .line 33
    :catch_1
    move-exception v0

    iget-object v0, p0, Lcom/alex/mimedicacion/Chrome;->act:Lcom/alex/mimedicacion/MainActivity;

    iput-object v1, v0, Lcom/alex/mimedicacion/MainActivity;->cb:Landroid/webkit/ValueCallback;

    iget-object v0, p0, Lcom/alex/mimedicacion/Chrome;->act:Lcom/alex/mimedicacion/MainActivity;

    invoke-virtual {v0}, Lcom/alex/mimedicacion/MainActivity;->dropCam()V

    move v0, v3

    goto :goto_5

    .line 31
    :catch_2
    move-exception v5

    goto :goto_6

    :cond_9
    move-object v0, v4

    goto :goto_4

    :cond_a
    move-object v0, v1

    goto :goto_2
.end method
