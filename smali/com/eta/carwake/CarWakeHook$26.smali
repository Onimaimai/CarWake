.class Lcom/eta/carwake/CarWakeHook$26;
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

    .line 1618
    iput-object p1, p0, Lcom/eta/carwake/CarWakeHook$26;->this$0:Lcom/eta/carwake/CarWakeHook;

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 11

    .line 1622
    const-string v0, "com.xiaomi.voiceassistant.VoiceService"

    const-string v1, "com.miui.carlink"

    :try_start_0
    iget-object v2, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    if-eqz v2, :cond_5

    iget-object v2, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    array-length v2, v2

    const/4 v3, 0x1

    if-lt v2, v3, :cond_5

    iget-object v2, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v4, 0x0

    aget-object v2, v2, v4

    instance-of v2, v2, Landroid/content/Intent;

    if-nez v2, :cond_0

    goto/16 :goto_3

    .line 1623
    :cond_0
    iget-object v2, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    aget-object v2, v2, v4

    check-cast v2, Landroid/content/Intent;

    .line 1624
    const-string v5, "com.miui.carlink.ACTION_DOCKER_VOICE_ICON_START_VOICE_ASSIST"

    invoke-virtual {v2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    return-void

    .line 1625
    :cond_1
    iget-object v2, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    check-cast v2, Landroid/content/Context;

    .line 1626
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    .line 1627
    invoke-static {}, Lcom/eta/carwake/CarWakeHook;->access$3200()Z

    move-result v7

    if-nez v7, :cond_2

    invoke-static {}, Lcom/eta/carwake/CarWakeHook;->access$3300()I

    move-result v7

    if-lez v7, :cond_2

    .line 1628
    invoke-static {}, Lcom/eta/carwake/CarWakeHook;->access$3400()J

    move-result-wide v7

    sub-long v7, v5, v7

    const-wide/32 v9, 0x1d4c0

    cmp-long v7, v7, v9

    if-gez v7, :cond_2

    move v4, v3

    goto :goto_0

    :cond_2
    nop

    .line 1629
    :goto_0
    invoke-static {v5, v6}, Lcom/eta/carwake/CarWakeHook;->access$3402(J)J

    .line 1630
    invoke-static {v5, v6}, Lcom/eta/carwake/CarWakeHook;->access$3102(J)J

    .line 1632
    if-nez v4, :cond_3

    .line 1633
    invoke-static {v3}, Lcom/eta/carwake/CarWakeHook;->access$3302(I)I

    .line 1634
    const-string p1, "CarWake: docker voice first round start"

    invoke-static {p1}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 1635
    return-void

    .line 1639
    :cond_3
    invoke-static {v3}, Lcom/eta/carwake/CarWakeHook;->access$3202(Z)Z

    .line 1640
    new-instance v3, Landroid/content/ComponentName;

    invoke-direct {v3, v1, v0}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V

    .line 1641
    const-string p1, "CarWake: taken over continuation round (CarWith restart suppressed)"

    invoke-static {p1}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 1643
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 1644
    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1645
    const-string v0, "com.miui.carlink.ACTION_FORCE_STOP_VOICE_ASSIST"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1647
    :try_start_1
    invoke-virtual {v2, p1}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1650
    goto :goto_1

    .line 1648
    :catchall_0
    move-exception p1

    .line 1649
    :try_start_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CarWake: takeover force-stop failed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 1652
    :goto_1
    new-instance p1, Lcom/eta/carwake/CarWakeHook$26$1;

    invoke-direct {p1, p0, v2}, Lcom/eta/carwake/CarWakeHook$26$1;-><init>(Lcom/eta/carwake/CarWakeHook$26;Landroid/content/Context;)V

    .line 1665
    invoke-static {}, Lcom/eta/carwake/CarWakeHook;->access$500()Landroid/os/Handler;

    move-result-object v0

    .line 1666
    if-eqz v0, :cond_4

    .line 1667
    const-wide/16 v1, 0x1a4

    invoke-virtual {v0, p1, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_2

    .line 1669
    :cond_4
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1672
    :goto_2
    goto :goto_4

    .line 1622
    :cond_5
    :goto_3
    return-void

    .line 1671
    :catchall_1
    move-exception p1

    .line 1673
    :goto_4
    return-void
.end method
