.class Lcom/eta/carwake/CarWakeHook$3;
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

    .line 294
    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 1

    .line 297
    invoke-static {}, Lcom/eta/carwake/CarWakeHook;->access$100()Landroid/app/Activity;

    move-result-object v0

    iget-object p1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    if-ne v0, p1, :cond_0

    const/4 p1, 0x0

    invoke-static {p1}, Lcom/eta/carwake/CarWakeHook;->access$102(Landroid/app/Activity;)Landroid/app/Activity;

    .line 298
    :cond_0
    return-void
.end method
