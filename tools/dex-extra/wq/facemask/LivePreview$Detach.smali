.class final Lwq/facemask/LivePreview$Detach;
.super Ljava/lang/Object;
.source "LivePreview.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lwq/facemask/LivePreview;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Detach"
.end annotation


# instance fields
.field final synthetic this$0:Lwq/facemask/LivePreview;


# direct methods
.method private constructor <init>(Lwq/facemask/LivePreview;)V
    .registers 2

    .line 220
    iput-object p1, p0, Lwq/facemask/LivePreview$Detach;->this$0:Lwq/facemask/LivePreview;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lwq/facemask/LivePreview;Lwq/facemask/LivePreview$Detach;)V
    .registers 3

    .line 220
    invoke-direct {p0, p1}, Lwq/facemask/LivePreview$Detach;-><init>(Lwq/facemask/LivePreview;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 223
    iget-object v0, p0, Lwq/facemask/LivePreview$Detach;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->parent:Landroid/view/ViewGroup;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$7(Lwq/facemask/LivePreview;)Landroid/view/ViewGroup;

    move-result-object v0

    iget-object v1, p0, Lwq/facemask/LivePreview$Detach;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;
    invoke-static {v1}, Lwq/facemask/LivePreview;->access$6(Lwq/facemask/LivePreview;)Landroid/widget/ImageView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 224
    return-void
.end method
