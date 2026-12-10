.class Lcom/eta/carwake/CarWakeHook$24;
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

    .line 1535
    iput-object p1, p0, Lcom/eta/carwake/CarWakeHook$24;->this$0:Lcom/eta/carwake/CarWakeHook;

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 2

    .line 1539
    :try_start_0
    invoke-static {}, Lcom/eta/carwake/CarWakeHook;->access$2500()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 1540
    :cond_0
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    if-eqz v0, :cond_3

    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    array-length v0, v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_1

    goto :goto_0

    .line 1541
    :cond_1
    iget-object p1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v0, 0x0

    aget-object p1, p1, v0

    .line 1542
    instance-of v1, p1, [B

    if-eqz v1, :cond_2

    .line 1543
    check-cast p1, [B

    invoke-static {p1, v0}, Ljava/util/Arrays;->fill([BB)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1546
    :cond_2
    goto :goto_1

    .line 1540
    :cond_3
    :goto_0
    return-void

    .line 1545
    :catchall_0
    move-exception p1

    .line 1547
    :goto_1
    return-void
.end method
