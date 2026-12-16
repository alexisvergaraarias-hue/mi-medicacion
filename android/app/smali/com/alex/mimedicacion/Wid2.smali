.class public Lcom/alex/mimedicacion/Wid2;
.super Landroid/appwidget/AppWidgetProvider;
.source "Wid2.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 3
    invoke-direct {p0}, Landroid/appwidget/AppWidgetProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public onUpdate(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;[I)V
    .locals 0

    .prologue
    .line 4
    invoke-static {p1}, Lcom/alex/mimedicacion/Nat;->updateWidgets(Landroid/content/Context;)V

    return-void
.end method
