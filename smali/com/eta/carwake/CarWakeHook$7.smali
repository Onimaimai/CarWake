.class Lcom/eta/carwake/CarWakeHook$7;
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


# direct methods
.method constructor <init>()V
    .locals 0

    .line 388
    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 0

    .line 396
    const-string p1, "after"

    invoke-static {p1}, Lcom/eta/carwake/CarWakeHook;->access$900(Ljava/lang/String;)V

    .line 397
    return-void
.end method

.method protected beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 0

    .line 391
    const-string p1, "before"

    invoke-static {p1}, Lcom/eta/carwake/CarWakeHook;->access$900(Ljava/lang/String;)V

    .line 392
    return-void
.end method
