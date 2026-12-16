.class Lcom/alex/mimedicacion/Nat$2;
.super Ljava/lang/Object;
.source "Nat.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/alex/mimedicacion/Nat;->update(Lcom/alex/mimedicacion/MainActivity;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Lcom/alex/mimedicacion/MainActivity;

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/alex/mimedicacion/MainActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 44
    iput-object p1, p0, Lcom/alex/mimedicacion/Nat$2;->val$a:Lcom/alex/mimedicacion/MainActivity;

    iput-object p2, p0, Lcom/alex/mimedicacion/Nat$2;->val$url:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 14

    .prologue
    const/4 v3, 0x0

    .line 45
    :try_start_0
    iget-object v0, p0, Lcom/alex/mimedicacion/Nat$2;->val$a:Lcom/alex/mimedicacion/MainActivity;

    const-string v1, "download"

    invoke-virtual {v0, v1}, Lcom/alex/mimedicacion/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/DownloadManager;

    .line 46
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/alex/mimedicacion/Nat$2;->val$a:Lcom/alex/mimedicacion/MainActivity;

    sget-object v4, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-virtual {v2, v4}, Lcom/alex/mimedicacion/MainActivity;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    const-string v4, "actualizacion.apk"

    invoke-direct {v1, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-virtual {v1}, Ljava/io/File;->delete()Z
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    .line 47
    :goto_0
    :try_start_2
    new-instance v1, Landroid/app/DownloadManager$Request;

    iget-object v2, p0, Lcom/alex/mimedicacion/Nat$2;->val$url:Ljava/lang/String;

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/app/DownloadManager$Request;-><init>(Landroid/net/Uri;)V

    .line 48
    const-string v2, "Mi medicaci\u00f3n: actualizaci\u00f3n"

    invoke-virtual {v1, v2}, Landroid/app/DownloadManager$Request;->setTitle(Ljava/lang/CharSequence;)Landroid/app/DownloadManager$Request;

    const-string v2, "application/vnd.android.package-archive"

    invoke-virtual {v1, v2}, Landroid/app/DownloadManager$Request;->setMimeType(Ljava/lang/String;)Landroid/app/DownloadManager$Request;

    .line 49
    iget-object v2, p0, Lcom/alex/mimedicacion/Nat$2;->val$a:Lcom/alex/mimedicacion/MainActivity;

    sget-object v4, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    const-string v5, "actualizacion.apk"

    invoke-virtual {v1, v2, v4, v5}, Landroid/app/DownloadManager$Request;->setDestinationInExternalFilesDir(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/app/DownloadManager$Request;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/app/DownloadManager$Request;->setNotificationVisibility(I)Landroid/app/DownloadManager$Request;

    .line 50
    invoke-virtual {v0, v1}, Landroid/app/DownloadManager;->enqueue(Landroid/app/DownloadManager$Request;)J

    move-result-wide v6

    const/4 v2, -0x1

    move v4, v3

    .line 51
    :goto_1
    const/16 v1, 0x708

    if-ge v4, v1, :cond_0

    const-wide/16 v8, 0x258

    invoke-static {v8, v9}, Ljava/lang/Thread;->sleep(J)V

    new-instance v1, Landroid/app/DownloadManager$Query;

    invoke-direct {v1}, Landroid/app/DownloadManager$Query;-><init>()V

    const/4 v5, 0x1

    new-array v5, v5, [J

    const/4 v8, 0x0

    aput-wide v6, v5, v8

    invoke-virtual {v1, v5}, Landroid/app/DownloadManager$Query;->setFilterById([J)Landroid/app/DownloadManager$Query;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/DownloadManager;->query(Landroid/app/DownloadManager$Query;)Landroid/database/Cursor;

    move-result-object v1

    if-nez v1, :cond_1

    .line 57
    :cond_0
    :goto_2
    iget-object v0, p0, Lcom/alex/mimedicacion/Nat$2;->val$a:Lcom/alex/mimedicacion/MainActivity;

    const-string v1, "window.__upd&&window.__upd(\'fail\')"

    invoke-static {v0, v1}, Lcom/alex/mimedicacion/Nat;->js(Lcom/alex/mimedicacion/MainActivity;Ljava/lang/String;)V

    .line 58
    :goto_3
    return-void

    .line 52
    :cond_1
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v5

    if-nez v5, :cond_2

    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    .line 58
    :catch_0
    move-exception v0

    iget-object v0, p0, Lcom/alex/mimedicacion/Nat$2;->val$a:Lcom/alex/mimedicacion/MainActivity;

    const-string v1, "window.__upd&&window.__upd(\'fail\')"

    invoke-static {v0, v1}, Lcom/alex/mimedicacion/Nat;->js(Lcom/alex/mimedicacion/MainActivity;Ljava/lang/String;)V

    goto :goto_3

    .line 53
    :cond_2
    :try_start_3
    const-string v5, "status"

    invoke-interface {v1, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    invoke-interface {v1, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    const-string v8, "bytes_so_far"

    invoke-interface {v1, v8}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v8

    invoke-interface {v1, v8}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v8

    const-string v10, "total_size"

    invoke-interface {v1, v10}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v10

    invoke-interface {v1, v10}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v10

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 54
    const/16 v1, 0x8

    if-ne v5, v1, :cond_3

    invoke-virtual {v0, v6, v7}, Landroid/app/DownloadManager;->getUriForDownloadedFile(J)Landroid/net/Uri;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "application/vnd.android.package-archive"

    invoke-virtual {v1, v0, v2}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    const v0, 0x10000001

    invoke-virtual {v1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    iget-object v0, p0, Lcom/alex/mimedicacion/Nat$2;->val$a:Lcom/alex/mimedicacion/MainActivity;

    invoke-virtual {v0, v1}, Lcom/alex/mimedicacion/MainActivity;->startActivity(Landroid/content/Intent;)V

    iget-object v0, p0, Lcom/alex/mimedicacion/Nat$2;->val$a:Lcom/alex/mimedicacion/MainActivity;

    const-string v1, "window.__upd&&window.__upd(\'ok\',100)"

    invoke-static {v0, v1}, Lcom/alex/mimedicacion/Nat;->js(Lcom/alex/mimedicacion/MainActivity;Ljava/lang/String;)V

    goto :goto_3

    .line 55
    :cond_3
    const/16 v1, 0x10

    if-ne v5, v1, :cond_4

    iget-object v0, p0, Lcom/alex/mimedicacion/Nat$2;->val$a:Lcom/alex/mimedicacion/MainActivity;

    const-string v1, "window.__upd&&window.__upd(\'fail\')"

    invoke-static {v0, v1}, Lcom/alex/mimedicacion/Nat;->js(Lcom/alex/mimedicacion/MainActivity;Ljava/lang/String;)V

    goto :goto_3

    .line 56
    :cond_4
    const-wide/16 v12, 0x0

    cmp-long v1, v10, v12

    if-lez v1, :cond_5

    const-wide/16 v12, 0x64

    mul-long/2addr v8, v12

    div-long/2addr v8, v10

    long-to-int v1, v8

    :goto_4
    if-eq v1, v2, :cond_6

    iget-object v2, p0, Lcom/alex/mimedicacion/Nat$2;->val$a:Lcom/alex/mimedicacion/MainActivity;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "window.__upd&&window.__upd(\'dl\',"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, ")"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Lcom/alex/mimedicacion/Nat;->js(Lcom/alex/mimedicacion/MainActivity;Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_0

    .line 51
    :goto_5
    add-int/lit8 v4, v4, 0x1

    move v2, v1

    goto/16 :goto_1

    :cond_5
    move v1, v3

    .line 56
    goto :goto_4

    .line 46
    :catch_1
    move-exception v1

    goto/16 :goto_0

    :cond_6
    move v1, v2

    goto :goto_5
.end method
