.class public Lcom/alex/mimedicacion/Saver;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;

.field public act:Lcom/alex/mimedicacion/MainActivity;
.field public name:Ljava/lang/String;
.field public mime:Ljava/lang/String;

.method public constructor <init>()V
    .registers 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
    .registers 4
    :try_start
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.intent.action.CREATE_DOCUMENT"
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const-string v1, "android.intent.category.OPENABLE"
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;
    iget-object v1, p0, Lcom/alex/mimedicacion/Saver;->mime:Ljava/lang/String;
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;
    const-string v1, "android.intent.extra.TITLE"
    iget-object v2, p0, Lcom/alex/mimedicacion/Saver;->name:Ljava/lang/String;
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    iget-object v1, p0, Lcom/alex/mimedicacion/Saver;->act:Lcom/alex/mimedicacion/MainActivity;
    const/4 v2, 0x5
    invoke-virtual {v1, v0, v2}, Lcom/alex/mimedicacion/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :e
    :e
    return-void
.end method
