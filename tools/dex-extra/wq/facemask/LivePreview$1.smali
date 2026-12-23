.class Lwq/facemask/LivePreview$1;
.super Ljava/lang/Object;
.source "LivePreview.java"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lwq/facemask/LivePreview;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lwq/facemask/LivePreview;


# direct methods
.method constructor <init>(Lwq/facemask/LivePreview;)V
    .registers 2

    .line 105
    iput-object p1, p0, Lwq/facemask/LivePreview$1;->this$0:Lwq/facemask/LivePreview;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .registers 10

    .line 110
    iget-object p1, p0, Lwq/facemask/LivePreview$1;->this$0:Lwq/facemask/LivePreview;

    # invokes: Lwq/facemask/LivePreview;->layoutSquare()V
    invoke-static {p1}, Lwq/facemask/LivePreview;->access$0(Lwq/facemask/LivePreview;)V

    .line 111
    return-void
.end method
