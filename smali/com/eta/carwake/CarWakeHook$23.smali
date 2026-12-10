.class Lcom/eta/carwake/CarWakeHook$23;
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

    .line 1501
    iput-object p1, p0, Lcom/eta/carwake/CarWakeHook$23;->this$0:Lcom/eta/carwake/CarWakeHook;

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 7

    .line 1505
    :try_start_0
    invoke-static {}, Lcom/eta/carwake/CarWakeHook;->access$2500()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 1506
    :cond_0
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    if-eqz v0, :cond_6

    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    array-length v0, v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_1

    goto :goto_3

    .line 1507
    :cond_1
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    .line 1508
    iget-object p1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v2, 0x1

    aget-object p1, p1, v2

    .line 1509
    instance-of v3, p1, [B

    if-nez v3, :cond_2

    return-void

    .line 1510
    :cond_2
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 1511
    const-string v3, "MUSIC"

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 1514
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    invoke-static {}, Lcom/eta/carwake/CarWakeHook;->access$2600()J

    move-result-wide v5

    sub-long/2addr v3, v5

    const-wide/16 v5, 0x1388

    cmp-long v0, v3, v5

    if-gez v0, :cond_3

    goto :goto_0

    :cond_3
    move v2, v1

    .line 1515
    :goto_0
    invoke-static {}, Lcom/eta/carwake/CarWakeHook;->access$2100()Z

    move-result v0

    if-eqz v0, :cond_5

    if-eqz v2, :cond_5

    .line 1516
    check-cast p1, [B

    invoke-static {p1, v1}, Ljava/util/Arrays;->fill([BB)V

    .line 1517
    invoke-static {}, Lcom/eta/carwake/CarWakeHook;->access$2708()I

    goto :goto_1

    .line 1519
    :cond_4
    const-string p1, "TTS"

    invoke-virtual {v0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 1520
    invoke-static {}, Lcom/eta/carwake/CarWakeHook;->access$2808()I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    .line 1519
    :cond_5
    :goto_1
    nop

    .line 1523
    :goto_2
    goto :goto_4

    .line 1506
    :cond_6
    :goto_3
    return-void

    .line 1522
    :catchall_0
    move-exception p1

    .line 1524
    :goto_4
    return-void
.end method
