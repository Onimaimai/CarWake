.class Lcom/eta/carwake/CarWakeHook$12;
.super Ljava/lang/Object;
.source "CarWakeHook.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eta/carwake/CarWakeHook;->scheduleStartupQueue(Ljava/lang/ClassLoader;Landroid/content/Context;Landroid/os/Handler;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$actions:[I

.field final synthetic val$appCtx:Landroid/content/Context;

.field final synthetic val$cl:Ljava/lang/ClassLoader;

.field final synthetic val$idx:[I

.field final synthetic val$main:Landroid/os/Handler;

.field final synthetic val$waitHome:[I


# direct methods
.method constructor <init>([I[ILandroid/os/Handler;[ILjava/lang/ClassLoader;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 835
    iput-object p1, p0, Lcom/eta/carwake/CarWakeHook$12;->val$idx:[I

    iput-object p2, p0, Lcom/eta/carwake/CarWakeHook$12;->val$waitHome:[I

    iput-object p3, p0, Lcom/eta/carwake/CarWakeHook$12;->val$main:Landroid/os/Handler;

    iput-object p4, p0, Lcom/eta/carwake/CarWakeHook$12;->val$actions:[I

    iput-object p5, p0, Lcom/eta/carwake/CarWakeHook$12;->val$cl:Ljava/lang/ClassLoader;

    iput-object p6, p0, Lcom/eta/carwake/CarWakeHook$12;->val$appCtx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 838
    invoke-static {}, Lcom/eta/carwake/CarWakeHook;->access$600()Z

    move-result v0

    if-nez v0, :cond_0

    .line 839
    const-string v0, "CarWake: startup queue aborted (casting ended)"

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 840
    return-void

    .line 843
    :cond_0
    iget-object v0, p0, Lcom/eta/carwake/CarWakeHook$12;->val$idx:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    if-nez v0, :cond_1

    invoke-static {}, Lcom/eta/carwake/CarWakeHook;->access$000()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/eta/carwake/CarWakeHook$12;->val$waitHome:[I

    aget v0, v0, v1

    const/4 v2, 0x6

    if-ge v0, v2, :cond_1

    .line 844
    iget-object v0, p0, Lcom/eta/carwake/CarWakeHook$12;->val$waitHome:[I

    aget v2, v0, v1

    add-int/lit8 v2, v2, 0x1

    aput v2, v0, v1

    .line 845
    iget-object v0, p0, Lcom/eta/carwake/CarWakeHook$12;->val$main:Landroid/os/Handler;

    const-wide/16 v1, 0x7d0

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 846
    return-void

    .line 848
    :cond_1
    iget-object v0, p0, Lcom/eta/carwake/CarWakeHook$12;->val$idx:[I

    aget v0, v0, v1

    iget-object v2, p0, Lcom/eta/carwake/CarWakeHook$12;->val$actions:[I

    array-length v2, v2

    if-lt v0, v2, :cond_2

    return-void

    .line 849
    :cond_2
    iget-object v0, p0, Lcom/eta/carwake/CarWakeHook$12;->val$cl:Ljava/lang/ClassLoader;

    iget-object v2, p0, Lcom/eta/carwake/CarWakeHook$12;->val$appCtx:Landroid/content/Context;

    iget-object v3, p0, Lcom/eta/carwake/CarWakeHook$12;->val$actions:[I

    iget-object v4, p0, Lcom/eta/carwake/CarWakeHook$12;->val$idx:[I

    aget v4, v4, v1

    aget v3, v3, v4

    iget-object v4, p0, Lcom/eta/carwake/CarWakeHook$12;->val$idx:[I

    aget v4, v4, v1

    invoke-static {v0, v2, v3, v4}, Lcom/eta/carwake/CarWakeHook;->access$1600(Ljava/lang/ClassLoader;Landroid/content/Context;II)V

    .line 850
    iget-object v0, p0, Lcom/eta/carwake/CarWakeHook$12;->val$idx:[I

    aget v2, v0, v1

    add-int/lit8 v2, v2, 0x1

    aput v2, v0, v1

    .line 851
    iget-object v0, p0, Lcom/eta/carwake/CarWakeHook$12;->val$idx:[I

    aget v0, v0, v1

    iget-object v1, p0, Lcom/eta/carwake/CarWakeHook$12;->val$actions:[I

    array-length v1, v1

    if-ge v0, v1, :cond_3

    .line 852
    iget-object v0, p0, Lcom/eta/carwake/CarWakeHook$12;->val$main:Landroid/os/Handler;

    invoke-static {}, Lcom/eta/carwake/CarWakeHook;->access$1700()I

    move-result v1

    int-to-long v1, v1

    const-wide/16 v3, 0x3e8

    mul-long/2addr v1, v3

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 854
    :cond_3
    const-string v0, "CarWake: startup queue finished"

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 856
    :goto_0
    return-void
.end method
