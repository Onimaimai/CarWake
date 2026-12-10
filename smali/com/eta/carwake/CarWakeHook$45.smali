.class Lcom/eta/carwake/CarWakeHook$45;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "CarWake.java"


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 4

    :try_start_0
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    check-cast v0, Landroid/view/View;

    if-nez v0, :cond_skip

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I
    move-result v1

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I
    move-result v2

    if-lez v1, :cond_skip

    if-gtz v2, :cond_go

    return-void

    :cond_go
    const/4 v3, 0x2
    new-array v3, v3, [Ljava/lang/Object;
    const/4 p1, 0x0
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    aput-object v1, v3, p1
    const/4 p1, 0x1
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    aput-object v1, v3, p1

    const-string v1, "V"
    invoke-static {v0, v1, v3}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "CarWake: relayout after lyric toggle"
    invoke-static {v1}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    :cond_skip
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    return-void
.end method
