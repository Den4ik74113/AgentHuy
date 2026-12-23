.class Lwq/facemask/LivePreview$Worker$1;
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

.field private final synthetic val$frames:[Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lwq/facemask/LivePreview$Worker;[Landroid/graphics/Bitmap;)V
    .registers 3

    .line 1047
    iput-object p1, p0, Lwq/facemask/LivePreview$Worker$1;->this$1:Lwq/facemask/LivePreview$Worker;

    iput-object p2, p0, Lwq/facemask/LivePreview$Worker$1;->val$frames:[Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 1050
    iget-object v0, p0, Lwq/facemask/LivePreview$Worker$1;->val$frames:[Landroid/graphics/Bitmap;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    if-lt v2, v1, :cond_7

    .line 1055
    return-void

    .line 1050
    :cond_7
    aget-object v3, v0, v2

    .line 1051
    if-eqz v3, :cond_14

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v4

    if-nez v4, :cond_14

    .line 1052
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    .line 1050
    :cond_14
    add-int/lit8 v2, v2, 0x1

    goto :goto_4
.end method
