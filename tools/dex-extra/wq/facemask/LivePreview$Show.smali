.class final Lwq/facemask/LivePreview$Show;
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
    name = "Show"
.end annotation


# instance fields
.field private final frame:Landroid/graphics/Bitmap;

.field final synthetic this$0:Lwq/facemask/LivePreview;


# direct methods
.method constructor <init>(Lwq/facemask/LivePreview;Landroid/graphics/Bitmap;)V
    .registers 3

    .line 751
    iput-object p1, p0, Lwq/facemask/LivePreview$Show;->this$0:Lwq/facemask/LivePreview;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 752
    iput-object p2, p0, Lwq/facemask/LivePreview$Show;->frame:Landroid/graphics/Bitmap;

    .line 753
    return-void
.end method

.method private updateOverlays()V
    .registers 4

    .line 774
    invoke-static {}, Lwq/facemask/TrackSignals;->hudEnabled()Z

    move-result v0

    const-string v1, ""

    if-eqz v0, :cond_d

    invoke-static {}, Lwq/facemask/TrackSignals;->hudText()Ljava/lang/String;

    move-result-object v0

    goto :goto_e

    :cond_d
    move-object v0, v1

    .line 775
    :goto_e
    if-nez v0, :cond_11

    .line 776
    goto :goto_12

    .line 775
    :cond_11
    move-object v1, v0

    .line 778
    :goto_12
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_30

    .line 779
    iget-object v0, p0, Lwq/facemask/LivePreview$Show;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$21(Lwq/facemask/LivePreview;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-eq v0, v1, :cond_63

    .line 780
    iget-object v0, p0, Lwq/facemask/LivePreview$Show;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$21(Lwq/facemask/LivePreview;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 782
    goto :goto_63

    .line 783
    :cond_30
    iget-object v0, p0, Lwq/facemask/LivePreview$Show;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$21(Lwq/facemask/LivePreview;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4d

    .line 784
    iget-object v0, p0, Lwq/facemask/LivePreview$Show;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$21(Lwq/facemask/LivePreview;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 786
    :cond_4d
    iget-object v0, p0, Lwq/facemask/LivePreview$Show;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$21(Lwq/facemask/LivePreview;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_63

    .line 787
    iget-object v0, p0, Lwq/facemask/LivePreview$Show;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->hud:Landroid/widget/TextView;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$21(Lwq/facemask/LivePreview;)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 790
    :cond_63
    :goto_63
    invoke-static {}, Lwq/facemask/TrackSignals;->flashAlpha()F

    move-result v0

    .line 791
    iget-object v1, p0, Lwq/facemask/LivePreview$Show;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->flash:Landroid/view/View;
    invoke-static {v1}, Lwq/facemask/LivePreview;->access$22(Lwq/facemask/LivePreview;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getAlpha()F

    move-result v1

    sub-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v2, 0x3c23d70a    # 0.01f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_86

    .line 792
    iget-object v1, p0, Lwq/facemask/LivePreview$Show;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->flash:Landroid/view/View;
    invoke-static {v1}, Lwq/facemask/LivePreview;->access$22(Lwq/facemask/LivePreview;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setAlpha(F)V

    .line 794
    :cond_86
    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 757
    iget-object v0, p0, Lwq/facemask/LivePreview$Show;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->running:Z
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$8(Lwq/facemask/LivePreview;)Z

    move-result v0

    if-nez v0, :cond_9

    .line 758
    return-void

    .line 760
    :cond_9
    invoke-direct {p0}, Lwq/facemask/LivePreview$Show;->updateOverlays()V

    .line 761
    # getter for: Lwq/facemask/LivePreview;->cameraAllowed:Z
    invoke-static {}, Lwq/facemask/LivePreview;->access$10()Z

    move-result v0

    if-eqz v0, :cond_29

    iget-object v0, p0, Lwq/facemask/LivePreview$Show;->frame:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_29

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-eqz v0, :cond_1d

    goto :goto_29

    .line 765
    :cond_1d
    iget-object v0, p0, Lwq/facemask/LivePreview$Show;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$20(Lwq/facemask/LivePreview;)Landroid/widget/ImageView;

    move-result-object v0

    iget-object v1, p0, Lwq/facemask/LivePreview$Show;->frame:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 766
    return-void

    .line 762
    :cond_29
    :goto_29
    iget-object v0, p0, Lwq/facemask/LivePreview$Show;->this$0:Lwq/facemask/LivePreview;

    # getter for: Lwq/facemask/LivePreview;->view:Landroid/widget/ImageView;
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$20(Lwq/facemask/LivePreview;)Landroid/widget/ImageView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 763
    return-void
.end method
