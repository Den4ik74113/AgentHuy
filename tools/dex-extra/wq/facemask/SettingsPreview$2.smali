.class Lwq/facemask/SettingsPreview$2;
.super Ljava/lang/Object;
.source "SettingsPreview.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lwq/facemask/SettingsPreview;->releaseCameraAsync()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$active:Landroid/hardware/Camera;


# direct methods
.method constructor <init>(Landroid/hardware/Camera;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 266
    iput-object p1, p0, Lwq/facemask/SettingsPreview$2;->val$active:Landroid/hardware/Camera;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 269
    iget-object v0, p0, Lwq/facemask/SettingsPreview$2;->val$active:Landroid/hardware/Camera;

    # invokes: Lwq/facemask/SettingsPreview;->releaseDetached(Landroid/hardware/Camera;)V
    invoke-static {v0}, Lwq/facemask/SettingsPreview;->access$400(Landroid/hardware/Camera;)V

    .line 270
    return-void
.end method
