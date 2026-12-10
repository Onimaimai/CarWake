.class Lcom/eta/carwake/CarWakeHook$16;
.super Ljava/lang/Object;
.source "CarWakeHook.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eta/carwake/CarWakeHook;->schedulePauseOnDisconnect(Landroid/content/Context;Landroid/os/Handler;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$appCtx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1091
    iput-object p1, p0, Lcom/eta/carwake/CarWakeHook$16;->val$appCtx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1094
    iget-object v0, p0, Lcom/eta/carwake/CarWakeHook$16;->val$appCtx:Landroid/content/Context;

    const-string v1, "observer"

    invoke-static {v0, v1}, Lcom/eta/carwake/CarWakeHook;->access$1100(Landroid/content/Context;Ljava/lang/String;)V

    .line 1095
    return-void
.end method
