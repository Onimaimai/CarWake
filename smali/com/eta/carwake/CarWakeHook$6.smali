.class Lcom/eta/carwake/CarWakeHook$6;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "CarWakeHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eta/carwake/CarWakeHook;->installAutoOpenMusic(Ljava/lang/ClassLoader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private installed:Z

.field final synthetic val$cl:Ljava/lang/ClassLoader;


# direct methods
.method constructor <init>(Ljava/lang/ClassLoader;)V
    .locals 0

    .line 335
    iput-object p1, p0, Lcom/eta/carwake/CarWakeHook$6;->val$cl:Ljava/lang/ClassLoader;

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    .line 336
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/eta/carwake/CarWakeHook$6;->installed:Z

    .line 335
    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 10

    .line 340
    iget-boolean v0, p0, Lcom/eta/carwake/CarWakeHook$6;->installed:Z

    if-eqz v0, :cond_0

    return-void

    .line 341
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/eta/carwake/CarWakeHook$6;->installed:Z

    .line 343
    :try_start_0
    iget-object p1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v0, 0x0

    aget-object p1, p1, v0

    move-object v6, p1

    check-cast v6, Landroid/content/Context;

    .line 344
    invoke-static {v6}, Lcom/eta/carwake/CarWakeHook;->access$302(Landroid/content/Context;)Landroid/content/Context;

    .line 345
    invoke-static {v6}, Lcom/eta/carwake/CarWakeHook;->installVoiceBridge(Landroid/content/Context;)V

    iget-object v9, p0, Lcom/eta/carwake/CarWakeHook$6;->val$cl:Ljava/lang/ClassLoader;

    invoke-static {v9}, Lcom/eta/carwake/CarWakeHook;->installCoverFix(Ljava/lang/ClassLoader;)V

    invoke-static {v9}, Lcom/eta/carwake/CarWakeHook;->installCoverClick(Ljava/lang/ClassLoader;)V

    invoke-static {v9}, Lcom/eta/carwake/CarWakeHook;->installLyricColorFix(Ljava/lang/ClassLoader;)V

    .line 346
    invoke-static {}, Lcom/eta/carwake/CarWakeHook;->access$400()V

    .line 347
    invoke-virtual {v6}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    .line 348
    invoke-static {}, Lcom/eta/carwake/CarWakeHook;->access$500()Landroid/os/Handler;

    move-result-object v1

    .line 349
    if-eqz v1, :cond_1

    :goto_0
    move-object v7, v1

    goto :goto_1

    :cond_1
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    goto :goto_0

    .line 350
    :goto_1
    new-instance v8, Lcom/eta/carwake/CarWakeHook$6$1;

    iget-object v5, p0, Lcom/eta/carwake/CarWakeHook$6;->val$cl:Ljava/lang/ClassLoader;

    move-object v1, v8

    move-object v2, p0

    move-object v3, v7

    move-object v4, p1

    invoke-direct/range {v1 .. v7}, Lcom/eta/carwake/CarWakeHook$6$1;-><init>(Lcom/eta/carwake/CarWakeHook$6;Landroid/os/Handler;Landroid/content/ContentResolver;Ljava/lang/ClassLoader;Landroid/content/Context;Landroid/os/Handler;)V

    .line 372
    const-string v1, "ucar_casting_state"

    .line 373
    invoke-static {v1}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 372
    invoke-virtual {p1, v1, v0, v8}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 374
    const-string p1, "CarWake: casting-state observer registered"

    invoke-static {p1}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 377
    goto :goto_2

    .line 375
    :catchall_0
    move-exception p1

    .line 376
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CarWake: casting-state observer failed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 378
    :goto_2
    return-void
.end method
