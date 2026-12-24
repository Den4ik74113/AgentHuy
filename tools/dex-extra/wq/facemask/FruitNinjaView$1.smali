.class Lwq/facemask/FruitNinjaView$1;
.super Ljava/lang/Object;
.source "FruitNinjaView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lwq/facemask/FruitNinjaView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lwq/facemask/FruitNinjaView;


# direct methods
.method constructor <init>(Lwq/facemask/FruitNinjaView;)V
    .registers 2

    .line 52
    iput-object p1, p0, Lwq/facemask/FruitNinjaView$1;->this$0:Lwq/facemask/FruitNinjaView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 55
    iget-object v0, p0, Lwq/facemask/FruitNinjaView$1;->this$0:Lwq/facemask/FruitNinjaView;

    # invokes: Lwq/facemask/FruitNinjaView;->tick()V
    invoke-static {v0}, Lwq/facemask/FruitNinjaView;->access$0(Lwq/facemask/FruitNinjaView;)V

    .line 56
    return-void
.end method
