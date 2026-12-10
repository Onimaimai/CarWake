.class Lcom/eta/carwake/CarWakeHook$20;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "CarWakeHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eta/carwake/CarWakeHook;->handleLoadPackage(Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/eta/carwake/CarWakeHook;


# direct methods
.method constructor <init>(Lcom/eta/carwake/CarWakeHook;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1412
    iput-object p1, p0, Lcom/eta/carwake/CarWakeHook$20;->this$0:Lcom/eta/carwake/CarWakeHook;

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 3

    .line 1416
    :try_start_0
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    if-eqz v0, :cond_5

    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    array-length v0, v0

    const/4 v1, 0x1

    if-lt v0, v1, :cond_5

    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    instance-of v0, v0, Landroid/content/Intent;

    if-nez v0, :cond_0

    goto :goto_2

    .line 1417
    :cond_0
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    aget-object v0, v0, v1

    check-cast v0, Landroid/content/Intent;

    .line 1418
    const-string v1, "com.miui.voicetrigger.ACTION_VOICE_TRIGGER_START_VOICEASSIST"

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 1421
    :cond_1
    invoke-static {}, Lcom/eta/carwake/CarWakeHook;->access$400()V

    .line 1422
    invoke-static {}, Lcom/eta/carwake/CarWakeHook;->access$2200()Z

    move-result v0

    if-nez v0, :cond_2

    .line 1423
    const-string p1, "CarWake: voice wake disabled by settings, pass through"

    invoke-static {p1}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 1424
    return-void

    .line 1427
    :cond_2
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1428
    nop

    .line 1430
    :try_start_1
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "ucar_casting_state"

    invoke-static {v1, v2}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1432
    goto :goto_0

    .line 1431
    :catchall_0
    move-exception v1

    const/4 v1, 0x0

    .line 1433
    :goto_0
    :try_start_2
    const-string v2, "1"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return-void

    .line 1435
    :cond_3
    invoke-static {v0}, Lcom/eta/carwake/CarWakeHook;->requestCarVoice(Landroid/content/Context;)Z

    move-result v0

    .line 1436
    if-eqz v0, :cond_4

    .line 1437
    const-string v0, "CarWake: casting, voice wake redirected to CarWith docker voice"

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 1438
    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.miui.carlink"

    const-string v2, "com.xiaomi.voiceassistant.VoiceService"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V

    goto :goto_1

    .line 1440
    :cond_4
    const-string p1, "CarWake: casting, docker voice unavailable, fallback to phone XiaoAi"

    invoke-static {p1}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1444
    :goto_1
    goto :goto_3

    .line 1416
    :cond_5
    :goto_2
    return-void

    .line 1442
    :catchall_1
    move-exception p1

    .line 1443
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CarWake: redirect failed, fallback to phone XiaoAi: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 1445
    :goto_3
    return-void
.end method
