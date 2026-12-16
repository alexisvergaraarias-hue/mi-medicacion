.class public Lcom/alex/mimedicacion/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# instance fields
.field public askedCam:Z

.field public camUri:Landroid/net/Uri;

.field public cb:Landroid/webkit/ValueCallback;

.field public chooserGo:Ljava/lang/Runnable;

.field public pend:[B

.field public permReq:Landroid/webkit/PermissionRequest;

.field public web:Landroid/webkit/WebView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 3
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static qOf(Landroid/content/Intent;)Ljava/lang/String;
    .locals 3

    .prologue
    const/4 v0, 0x0

    .line 5
    if-nez p0, :cond_1

    :cond_0
    :goto_0
    return-object v0

    :cond_1
    const-string v1, "q"

    invoke-virtual {p0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    const-string v0, "[^a-z]"

    const-string v2, ""

    invoke-virtual {v1, v0, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method


# virtual methods
.method dropCam()V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 30
    iget-object v0, p0, Lcom/alex/mimedicacion/MainActivity;->camUri:Landroid/net/Uri;

    if-eqz v0, :cond_0

    :try_start_0
    invoke-virtual {p0}, Lcom/alex/mimedicacion/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/alex/mimedicacion/MainActivity;->camUri:Landroid/net/Uri;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    iput-object v4, p0, Lcom/alex/mimedicacion/MainActivity;->camUri:Landroid/net/Uri;

    :cond_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public listen()V
    .locals 1

    .prologue
    .line 29
    new-instance v0, Lcom/alex/mimedicacion/MainActivity$1;

    invoke-direct {v0, p0}, Lcom/alex/mimedicacion/MainActivity$1;-><init>(Lcom/alex/mimedicacion/MainActivity;)V

    invoke-virtual {p0, v0}, Lcom/alex/mimedicacion/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 6

    .prologue
    const/4 v4, -0x1

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 15
    const/4 v3, 0x5

    if-ne p1, v3, :cond_1

    if-ne p2, v4, :cond_b

    if-eqz p3, :cond_b

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v3

    if-eqz v3, :cond_b

    :try_start_0
    invoke-virtual {p0}, Lcom/alex/mimedicacion/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object v3

    iget-object v4, p0, Lcom/alex/mimedicacion/MainActivity;->pend:[B

    invoke-virtual {v3, v4}, Ljava/io/OutputStream;->write([B)V

    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V

    const/4 v3, 0x0

    iput-object v3, p0, Lcom/alex/mimedicacion/MainActivity;->pend:[B
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 16
    :goto_0
    iget-object v1, p0, Lcom/alex/mimedicacion/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "window.__saved&&window.__saved("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ")"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 24
    :cond_0
    :goto_1
    return-void

    .line 15
    :catch_0
    move-exception v0

    move v0, v1

    goto :goto_0

    .line 17
    :cond_1
    const/16 v3, 0x9

    if-ne p1, v3, :cond_2

    if-ne p2, v4, :cond_a

    if-eqz p3, :cond_a

    :try_start_1
    const-string v0, "android.speech.extra.RESULTS"

    invoke-virtual {p3, v0}, Landroid/content/Intent;->getStringArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_a

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    .line 18
    :goto_2
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/alex/mimedicacion/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "window.__voice&&window.__voice("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v0}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ")"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    goto :goto_1

    .line 17
    :catch_1
    move-exception v0

    move-object v0, v2

    goto :goto_2

    .line 19
    :cond_2
    if-ne p1, v0, :cond_0

    .line 20
    if-ne p2, v4, :cond_9

    if-eqz p3, :cond_3

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v3

    :goto_3
    if-nez v3, :cond_4

    if-eqz p3, :cond_4

    invoke-virtual {p3}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object v4

    if-eqz v4, :cond_4

    invoke-virtual {p3}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ClipData;->getItemCount()I

    move-result v4

    new-array v0, v4, [Landroid/net/Uri;

    move v3, v1

    :goto_4
    if-ge v3, v4, :cond_5

    invoke-virtual {p3}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object v5

    invoke-virtual {v5, v3}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/ClipData$Item;->getUri()Landroid/net/Uri;

    move-result-object v5

    aput-object v5, v0, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_3
    move-object v3, v2

    goto :goto_3

    .line 21
    :cond_4
    if-eqz v3, :cond_8

    new-array v0, v0, [Landroid/net/Uri;

    aput-object v3, v0, v1

    .line 22
    :cond_5
    :goto_5
    if-eqz v0, :cond_6

    iget-object v3, p0, Lcom/alex/mimedicacion/MainActivity;->camUri:Landroid/net/Uri;

    if-eqz v3, :cond_7

    array-length v3, v0

    if-eqz v3, :cond_6

    iget-object v3, p0, Lcom/alex/mimedicacion/MainActivity;->camUri:Landroid/net/Uri;

    aget-object v1, v0, v1

    invoke-virtual {v3, v1}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    :cond_6
    invoke-virtual {p0}, Lcom/alex/mimedicacion/MainActivity;->dropCam()V

    .line 23
    :cond_7
    iget-object v1, p0, Lcom/alex/mimedicacion/MainActivity;->cb:Landroid/webkit/ValueCallback;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/alex/mimedicacion/MainActivity;->cb:Landroid/webkit/ValueCallback;

    invoke-interface {v1, v0}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    iput-object v2, p0, Lcom/alex/mimedicacion/MainActivity;->cb:Landroid/webkit/ValueCallback;

    goto/16 :goto_1

    .line 21
    :cond_8
    iget-object v3, p0, Lcom/alex/mimedicacion/MainActivity;->camUri:Landroid/net/Uri;

    if-eqz v3, :cond_9

    new-array v0, v0, [Landroid/net/Uri;

    iget-object v3, p0, Lcom/alex/mimedicacion/MainActivity;->camUri:Landroid/net/Uri;

    aput-object v3, v0, v1

    goto :goto_5

    :cond_9
    move-object v0, v2

    goto :goto_5

    :cond_a
    move-object v0, v2

    goto/16 :goto_2

    :cond_b
    move v0, v1

    goto/16 :goto_0
.end method

.method public onBackPressed()V
    .locals 3

    .prologue
    .line 13
    iget-object v0, p0, Lcom/alex/mimedicacion/MainActivity;->web:Landroid/webkit/WebView;

    const-string v1, "(window.__back&&window.__back())?1:0"

    new-instance v2, Lcom/alex/mimedicacion/BackCb;

    invoke-direct {v2, p0}, Lcom/alex/mimedicacion/BackCb;-><init>(Lcom/alex/mimedicacion/MainActivity;)V

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x1

    .line 6
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 7
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_0

    const-string v0, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, v0}, Lcom/alex/mimedicacion/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_0

    new-array v0, v2, [Ljava/lang/String;

    const-string v1, "android.permission.POST_NOTIFICATIONS"

    aput-object v1, v0, v3

    const/4 v1, 0x3

    invoke-virtual {p0, v0, v1}, Lcom/alex/mimedicacion/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    .line 8
    :cond_0
    new-instance v0, Landroid/webkit/WebView;

    invoke-direct {v0, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/alex/mimedicacion/MainActivity;->web:Landroid/webkit/WebView;

    iget-object v0, p0, Lcom/alex/mimedicacion/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setDatabaseEnabled(Z)V

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setAllowContentAccess(Z)V

    invoke-virtual {v0, v3}, Landroid/webkit/WebSettings;->setMediaPlaybackRequiresUserGesture(Z)V

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setTextZoom(I)V

    .line 9
    iget-object v0, p0, Lcom/alex/mimedicacion/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v1, Lcom/alex/mimedicacion/Client;

    invoke-direct {v1, p0}, Lcom/alex/mimedicacion/Client;-><init>(Lcom/alex/mimedicacion/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    iget-object v0, p0, Lcom/alex/mimedicacion/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v1, Lcom/alex/mimedicacion/Chrome;

    invoke-direct {v1, p0}, Lcom/alex/mimedicacion/Chrome;-><init>(Lcom/alex/mimedicacion/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    iget-object v0, p0, Lcom/alex/mimedicacion/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v1, Lcom/alex/mimedicacion/Bridge;

    invoke-direct {v1, p0}, Lcom/alex/mimedicacion/Bridge;-><init>(Lcom/alex/mimedicacion/MainActivity;)V

    const-string v2, "Android"

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/alex/mimedicacion/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {p0, v0}, Lcom/alex/mimedicacion/MainActivity;->setContentView(Landroid/view/View;)V

    .line 10
    invoke-virtual {p0}, Lcom/alex/mimedicacion/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-static {v0}, Lcom/alex/mimedicacion/MainActivity;->qOf(Landroid/content/Intent;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/alex/mimedicacion/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "https://appassets.androidplatform.net/www/index.html"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-eqz v0, :cond_1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "#q="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 11
    return-void

    .line 10
    :cond_1
    const-string v0, ""

    goto :goto_0
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 4

    .prologue
    .line 12
    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    invoke-virtual {p0, p1}, Lcom/alex/mimedicacion/MainActivity;->setIntent(Landroid/content/Intent;)V

    invoke-static {p1}, Lcom/alex/mimedicacion/MainActivity;->qOf(Landroid/content/Intent;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/alex/mimedicacion/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/alex/mimedicacion/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "window.__quick&&window.__quick(\'"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\')"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    :cond_0
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 5

    .prologue
    const/4 v4, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 25
    if-eqz p3, :cond_2

    array-length v0, p3

    if-lez v0, :cond_2

    aget v0, p3, v2

    if-nez v0, :cond_2

    move v0, v1

    .line 26
    :goto_0
    const/4 v3, 0x7

    if-ne p1, v3, :cond_0

    iget-object v3, p0, Lcom/alex/mimedicacion/MainActivity;->permReq:Landroid/webkit/PermissionRequest;

    if-eqz v3, :cond_0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/alex/mimedicacion/MainActivity;->permReq:Landroid/webkit/PermissionRequest;

    new-array v1, v1, [Ljava/lang/String;

    const-string v3, "android.webkit.resource.VIDEO_CAPTURE"

    aput-object v3, v1, v2

    invoke-virtual {v0, v1}, Landroid/webkit/PermissionRequest;->grant([Ljava/lang/String;)V

    :goto_1
    iput-object v4, p0, Lcom/alex/mimedicacion/MainActivity;->permReq:Landroid/webkit/PermissionRequest;

    .line 27
    :cond_0
    const/16 v0, 0x8

    if-ne p1, v0, :cond_1

    iget-object v0, p0, Lcom/alex/mimedicacion/MainActivity;->chooserGo:Ljava/lang/Runnable;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/alex/mimedicacion/MainActivity;->chooserGo:Ljava/lang/Runnable;

    iput-object v4, p0, Lcom/alex/mimedicacion/MainActivity;->chooserGo:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 28
    :cond_1
    return-void

    :cond_2
    move v0, v2

    .line 25
    goto :goto_0

    .line 26
    :cond_3
    iget-object v0, p0, Lcom/alex/mimedicacion/MainActivity;->permReq:Landroid/webkit/PermissionRequest;

    invoke-virtual {v0}, Landroid/webkit/PermissionRequest;->deny()V

    goto :goto_1
.end method

.method protected onResume()V
    .locals 2

    .prologue
    .line 31
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    :try_start_0
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lcom/alex/mimedicacion/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    const/4 v1, 0x7

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->cancel(I)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method
