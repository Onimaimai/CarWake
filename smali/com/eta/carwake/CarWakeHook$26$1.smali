.class Lcom/eta/carwake/CarWakeHook$26$1;
.super Ljava/lang/Object;
.source "CarWakeHook.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eta/carwake/CarWakeHook$26;->beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/eta/carwake/CarWakeHook$26;

.field final synthetic val$ctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Lcom/eta/carwake/CarWakeHook$26;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1652
    iput-object p2, p0, Lcom/eta/carwake/CarWakeHook$26$1;->val$ctx:Landroid/content/Context;

    iput-object p1, p0, Lcom/eta/carwake/CarWakeHook$26$1;->this$1:Lcom/eta/carwake/CarWakeHook$26;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1656
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/eta/carwake/CarWakeHook$26$1;->val$ctx:Landroid/content/Context;

    invoke-static {}, Lcom/eta/carwake/CarWakeHook;->access$2300()Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 1657
    const-string v1, "CarWake: takeover round started (clean)"

    invoke-static {v1}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1661
    :goto_0
    invoke-static {v0}, Lcom/eta/carwake/CarWakeHook;->access$3202(Z)Z

    .line 1662
    goto :goto_1

    .line 1658
    :catchall_0
    move-exception v1

    .line 1659
    :try_start_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "CarWake: takeover start failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    .line 1663
    :goto_1
    return-void

    .line 1661
    :catchall_1
    move-exception v1

    invoke-static {v0}, Lcom/eta/carwake/CarWakeHook;->access$3202(Z)Z

    .line 1662
    throw v1
.end method
