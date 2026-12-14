.class Lwq/facemask/LivePreview$3;
.super Ljava/lang/Object;
.source "LivePreview.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lwq/facemask/LivePreview;->setCameraAllowed(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$preview:Lwq/facemask/LivePreview;


# direct methods
.method constructor <init>(Lwq/facemask/LivePreview;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 230
    iput-object p1, p0, Lwq/facemask/LivePreview$3;->val$preview:Lwq/facemask/LivePreview;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 233
    iget-object v0, p0, Lwq/facemask/LivePreview$3;->val$preview:Lwq/facemask/LivePreview;

    # invokes: Lwq/facemask/LivePreview;->applyGate()V
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$300(Lwq/facemask/LivePreview;)V

    .line 234
    return-void
.end method
