.class Lcom/alex/mimedicacion/Chrome$2;
.super Ljava/lang/Object;
.source "Chrome.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/alex/mimedicacion/Chrome;->onShowFileChooser(Landroid/webkit/WebView;Landroid/webkit/ValueCallback;Landroid/webkit/WebChromeClient$FileChooserParams;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/alex/mimedicacion/Chrome;

.field final synthetic val$p:Landroid/webkit/WebChromeClient$FileChooserParams;

.field final synthetic val$w:Landroid/webkit/WebView;


# direct methods
.method constructor <init>(Lcom/alex/mimedicacion/Chrome;Landroid/webkit/WebView;Landroid/webkit/WebChromeClient$FileChooserParams;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 16
    iput-object p1, p0, Lcom/alex/mimedicacion/Chrome$2;->this$0:Lcom/alex/mimedicacion/Chrome;

    iput-object p2, p0, Lcom/alex/mimedicacion/Chrome$2;->val$w:Landroid/webkit/WebView;

    iput-object p3, p0, Lcom/alex/mimedicacion/Chrome$2;->val$p:Landroid/webkit/WebChromeClient$FileChooserParams;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 16
    iget-object v0, p0, Lcom/alex/mimedicacion/Chrome$2;->this$0:Lcom/alex/mimedicacion/Chrome;

    iget-object v0, v0, Lcom/alex/mimedicacion/Chrome;->act:Lcom/alex/mimedicacion/MainActivity;

    iget-object v0, v0, Lcom/alex/mimedicacion/MainActivity;->cb:Landroid/webkit/ValueCallback;

    iget-object v1, p0, Lcom/alex/mimedicacion/Chrome$2;->this$0:Lcom/alex/mimedicacion/Chrome;

    iget-object v1, v1, Lcom/alex/mimedicacion/Chrome;->act:Lcom/alex/mimedicacion/MainActivity;

    const/4 v2, 0x0

    iput-object v2, v1, Lcom/alex/mimedicacion/MainActivity;->cb:Landroid/webkit/ValueCallback;

    iget-object v1, p0, Lcom/alex/mimedicacion/Chrome$2;->this$0:Lcom/alex/mimedicacion/Chrome;

    iget-object v2, p0, Lcom/alex/mimedicacion/Chrome$2;->val$w:Landroid/webkit/WebView;

    iget-object v3, p0, Lcom/alex/mimedicacion/Chrome$2;->val$p:Landroid/webkit/WebChromeClient$FileChooserParams;

    invoke-virtual {v1, v2, v0, v3}, Lcom/alex/mimedicacion/Chrome;->show(Landroid/webkit/WebView;Landroid/webkit/ValueCallback;Landroid/webkit/WebChromeClient$FileChooserParams;)Z

    return-void
.end method
