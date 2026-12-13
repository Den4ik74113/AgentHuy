.class Lwq/facemask/LivePreview$Worker$2;
.super Ljava/lang/Object;
.source "LivePreview.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lwq/facemask/LivePreview$Worker;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lwq/facemask/LivePreview$Worker;


# direct methods
.method constructor <init>(Lwq/facemask/LivePreview$Worker;)V
    .registers 2

    .line 383
    iput-object p1, p0, Lwq/facemask/LivePreview$Worker$2;->this$1:Lwq/facemask/LivePreview$Worker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 386
    iget-object v0, p0, Lwq/facemask/LivePreview$Worker$2;->this$1:Lwq/facemask/LivePreview$Worker;

    # getter for: Lwq/facemask/LivePreview$Worker;->this$0:Lwq/facemask/LivePreview;
    invoke-static {v0}, Lwq/facemask/LivePreview$Worker;->access$1(Lwq/facemask/LivePreview$Worker;)Lwq/facemask/LivePreview;

    move-result-object v0

    # invokes: Lwq/facemask/LivePreview;->detach()V
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$13(Lwq/facemask/LivePreview;)V

    .line 387
    return-void
.end method
