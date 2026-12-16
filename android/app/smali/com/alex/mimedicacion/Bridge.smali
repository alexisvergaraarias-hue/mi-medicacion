.class public Lcom/alex/mimedicacion/Bridge;
.super Ljava/lang/Object;

.field public act:Lcom/alex/mimedicacion/MainActivity;

.method public constructor <init>(Lcom/alex/mimedicacion/MainActivity;)V
    .registers 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/alex/mimedicacion/Bridge;->act:Lcom/alex/mimedicacion/MainActivity;
    return-void
.end method

.method public save(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 10
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation
    :try_start
    new-instance v0, Landroid/content/ContentValues;
    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V
    const-string v1, "_display_name"
    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    const-string v1, "mime_type"
    invoke-virtual {v0, v1, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    iget-object v1, p0, Lcom/alex/mimedicacion/Bridge;->act:Lcom/alex/mimedicacion/MainActivity;
    invoke-virtual {v1}, Lcom/alex/mimedicacion/MainActivity;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
    sget-object v2, Landroid/provider/MediaStore$Downloads;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;
    invoke-virtual {v1, v2, v0}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    move-result-object v2
    invoke-virtual {v1, v2}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;
    move-result-object v3
    const-string v4, "UTF-8"
    invoke-virtual {p2, v4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B
    move-result-object v4
    invoke-virtual {v3, v4}, Ljava/io/OutputStream;->write([B)V
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :e
    const/4 v0, 0x1
    return v0
    :e
    const/4 v0, 0x0
    return v0
.end method

.method public bar(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 6
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation
    new-instance v0, Lcom/alex/mimedicacion/Bar;
    invoke-direct {v0}, Lcom/alex/mimedicacion/Bar;-><init>()V
    iget-object v1, p0, Lcom/alex/mimedicacion/Bridge;->act:Lcom/alex/mimedicacion/MainActivity;
    iput-object v1, v0, Lcom/alex/mimedicacion/Bar;->act:Lcom/alex/mimedicacion/MainActivity;
    iput-object p1, v0, Lcom/alex/mimedicacion/Bar;->top:Ljava/lang/String;
    iput-object p2, v0, Lcom/alex/mimedicacion/Bar;->bot:Ljava/lang/String;
    iput p3, v0, Lcom/alex/mimedicacion/Bar;->flags:I
    invoke-virtual {v1, v0}, Lcom/alex/mimedicacion/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    return-void
.end method

.method public schedule(Ljava/lang/String;)V
    .registers 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation
    :try_start
    iget-object v0, p0, Lcom/alex/mimedicacion/Bridge;->act:Lcom/alex/mimedicacion/MainActivity;
    invoke-virtual {v0}, Lcom/alex/mimedicacion/MainActivity;->getApplicationContext()Landroid/content/Context;
    move-result-object v0
    invoke-static {v0, p1}, Lcom/alex/mimedicacion/Alarms;->schedule(Landroid/content/Context;Ljava/lang/String;)V
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :e
    :e
    return-void
.end method

.method public saveAs(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation
    :try_start
    iget-object v0, p0, Lcom/alex/mimedicacion/Bridge;->act:Lcom/alex/mimedicacion/MainActivity;
    const/4 v1, 0x0
    invoke-static {p2, v1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B
    move-result-object v1
    iput-object v1, v0, Lcom/alex/mimedicacion/MainActivity;->pend:[B
    new-instance v1, Lcom/alex/mimedicacion/Saver;
    invoke-direct {v1}, Lcom/alex/mimedicacion/Saver;-><init>()V
    iput-object v0, v1, Lcom/alex/mimedicacion/Saver;->act:Lcom/alex/mimedicacion/MainActivity;
    iput-object p1, v1, Lcom/alex/mimedicacion/Saver;->name:Ljava/lang/String;
    iput-object p3, v1, Lcom/alex/mimedicacion/Saver;->mime:Ljava/lang/String;
    invoke-virtual {v0, v1}, Lcom/alex/mimedicacion/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :e
    :e
    return-void
.end method

.method public pending()Ljava/lang/String;
    .registers 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation
    iget-object v0, p0, Lcom/alex/mimedicacion/Bridge;->act:Lcom/alex/mimedicacion/MainActivity;
    invoke-static {v0}, Lcom/alex/mimedicacion/Nat;->takePend(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public autoSave(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation
    iget-object v0, p0, Lcom/alex/mimedicacion/Bridge;->act:Lcom/alex/mimedicacion/MainActivity;
    invoke-static {v0, p1, p2}, Lcom/alex/mimedicacion/Nat;->autoSave(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z
    move-result v0
    return v0
.end method

.method public http(Ljava/lang/String;)Ljava/lang/String;
    .registers 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation
    invoke-static {p1}, Lcom/alex/mimedicacion/Nat;->http(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public listen()V
    .registers 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation
    iget-object v0, p0, Lcom/alex/mimedicacion/Bridge;->act:Lcom/alex/mimedicacion/MainActivity;
    invoke-virtual {v0}, Lcom/alex/mimedicacion/MainActivity;->listen()V
    return-void
.end method

.method public update(Ljava/lang/String;)V
    .registers 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation
    iget-object v0, p0, Lcom/alex/mimedicacion/Bridge;->act:Lcom/alex/mimedicacion/MainActivity;
    invoke-static {v0, p1}, Lcom/alex/mimedicacion/Nat;->update(Lcom/alex/mimedicacion/MainActivity;Ljava/lang/String;)V
    return-void
.end method
