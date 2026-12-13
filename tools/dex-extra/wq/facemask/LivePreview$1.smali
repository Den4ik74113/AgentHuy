.class Lwq/facemask/LivePreview$1;
.super Ljava/lang/Object;
.source "LivePreview.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lwq/facemask/LivePreview;->shutdown()V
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

    .line 130
    iput-object p1, p0, Lwq/facemask/LivePreview$1;->this$0:Lwq/facemask/LivePreview;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 133
    iget-object v0, p0, Lwq/facemask/LivePreview$1;->this$0:Lwq/facemask/LivePreview;

    # invokes: Lwq/facemask/LivePreview;->detach()V
    invoke-static {v0}, Lwq/facemask/LivePreview;->access$12(Lwq/facemask/LivePreview;)V

    .line 134
    return-void
.end method
