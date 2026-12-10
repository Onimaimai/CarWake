.class Lcom/eta/carwake/CarWakeHook$6$1;
.super Landroid/database/ContentObserver;
.source "CarWakeHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eta/carwake/CarWakeHook$6;->afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/eta/carwake/CarWakeHook$6;

.field final synthetic val$appCtx:Landroid/content/Context;

.field final synthetic val$cl:Ljava/lang/ClassLoader;

.field final synthetic val$cr:Landroid/content/ContentResolver;

.field final synthetic val$main:Landroid/os/Handler;


# direct methods
.method constructor <init>(Lcom/eta/carwake/CarWakeHook$6;Landroid/os/Handler;Landroid/content/ContentResolver;Ljava/lang/ClassLoader;Landroid/content/Context;Landroid/os/Handler;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 350
    iput-object p3, p0, Lcom/eta/carwake/CarWakeHook$6$1;->val$cr:Landroid/content/ContentResolver;

    iput-object p4, p0, Lcom/eta/carwake/CarWakeHook$6$1;->val$cl:Ljava/lang/ClassLoader;

    iput-object p5, p0, Lcom/eta/carwake/CarWakeHook$6$1;->val$appCtx:Landroid/content/Context;

    iput-object p6, p0, Lcom/eta/carwake/CarWakeHook$6$1;->val$main:Landroid/os/Handler;

    iput-object p1, p0, Lcom/eta/carwake/CarWakeHook$6$1;->this$0:Lcom/eta/carwake/CarWakeHook$6;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .locals 4

    .line 354
    :try_start_0
    iget-object p1, p0, Lcom/eta/carwake/CarWakeHook$6$1;->val$cr:Landroid/content/ContentResolver;

    const-string v0, "ucar_casting_state"

    invoke-static {p1, v0}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 355
    const-string v0, "1"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 356
    invoke-static {}, Lcom/eta/carwake/CarWakeHook;->access$600()Z

    move-result v1

    .line 357
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "CarWake: casting state change: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " -> "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " (raw="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, ")"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 359
    if-eqz v0, :cond_0

    if-nez v1, :cond_0

    .line 361
    iget-object p1, p0, Lcom/eta/carwake/CarWakeHook$6$1;->val$cl:Ljava/lang/ClassLoader;

    iget-object v1, p0, Lcom/eta/carwake/CarWakeHook$6$1;->val$appCtx:Landroid/content/Context;

    iget-object v2, p0, Lcom/eta/carwake/CarWakeHook$6$1;->val$main:Landroid/os/Handler;

    invoke-static {p1, v1, v2}, Lcom/eta/carwake/CarWakeHook;->access$700(Ljava/lang/ClassLoader;Landroid/content/Context;Landroid/os/Handler;)V

    goto :goto_0

    .line 362
    :cond_0
    if-nez v0, :cond_1

    .line 364
    iget-object p1, p0, Lcom/eta/carwake/CarWakeHook$6$1;->val$appCtx:Landroid/content/Context;

    iget-object v1, p0, Lcom/eta/carwake/CarWakeHook$6$1;->val$main:Landroid/os/Handler;

    invoke-static {p1, v1}, Lcom/eta/carwake/CarWakeHook;->access$800(Landroid/content/Context;Landroid/os/Handler;)V

    .line 366
    :cond_1
    :goto_0
    invoke-static {v0}, Lcom/eta/carwake/CarWakeHook;->access$602(Z)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 369
    goto :goto_1

    .line 367
    :catchall_0
    move-exception p1

    .line 368
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CarWake: casting-state observer error: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 370
    :goto_1
    return-void
.end method
