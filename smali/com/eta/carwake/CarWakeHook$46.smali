.class public Lcom/eta/carwake/CarWakeHook$46;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "CarWakeHook.java"


# static fields
.field private static logCount:I


# instance fields
.field private final a:Ljava/lang/ClassLoader;


# direct methods
.method constructor <init>(Ljava/lang/ClassLoader;)V
    .locals 1

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    iput-object p1, p0, Lcom/eta/carwake/CarWakeHook$46;->a:Ljava/lang/ClassLoader;

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 12

    :try_start_0
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    check-cast v0, Landroid/view/View;

    invoke-virtual {p1}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->getResult()Ljava/lang/Object;
    move-result-object v1

    instance-of v8, v1, Ljava/lang/Integer;
    if-eqz v8, :done

    check-cast v1, Ljava/lang/Integer;
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I
    move-result v10

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v2

    iget-object v3, p0, Lcom/eta/carwake/CarWakeHook$46;->a:Ljava/lang/ClassLoader;

    const-string v6, "com.carwith.common.utils.l0"
    invoke-static {v6, v3}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;
    move-result-object v4

    const/4 v8, 0x0
    new-array v5, v8, [Ljava/lang/Object;

    const-string v6, "i"
    invoke-static {v4, v6, v5}, Lde/robv/android/xposed/XposedHelpers;->callStaticMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v7

    const-string v6, "d"
    invoke-static {v7, v6, v5}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v7

    check-cast v7, Ljava/lang/Integer;
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I
    move-result v8

    const/4 v9, 0x3
    if-eq v8, v9, :done

    const-string v6, "com.carwith.launcher.R$color"
    invoke-static {v6, v3}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;
    move-result-object v4

    const-string v6, "lrc_text_default"
    invoke-static {v4, v6}, Lde/robv/android/xposed/XposedHelpers;->getStaticIntField(Ljava/lang/Class;Ljava/lang/String;)I
    move-result v8

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v7

    check-cast v7, Landroid/content/res/Resources;
    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getColor(I)I
    move-result v9

    if-ne v10, v9, :done

    const v8, -0x67000000

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v7
    invoke-virtual {p1, v7}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V

    sget v11, Lcom/eta/carwake/CarWakeHook$46;->logCount:I
    const/4 v9, 0x3
    if-ge v11, v9, :done

    add-int/lit8 v11, v11, 0x1
    sput v11, Lcom/eta/carwake/CarWakeHook$46;->logCount:I

    const-string v6, "CarWake: lyric non-current color -> dark (day mode)"
    invoke-static {v6}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    :done
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    return-void
.end method
