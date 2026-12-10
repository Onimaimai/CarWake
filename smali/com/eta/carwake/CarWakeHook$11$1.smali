.class Lcom/eta/carwake/CarWakeHook$11$1;
.super Ljava/lang/Object;
.source "CarWakeHook.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eta/carwake/CarWakeHook$11;->onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/eta/carwake/CarWakeHook$11;

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$self:Landroid/content/ServiceConnection;


# direct methods
.method constructor <init>(Lcom/eta/carwake/CarWakeHook$11;Landroid/content/Context;Landroid/content/ServiceConnection;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 681
    iput-object p2, p0, Lcom/eta/carwake/CarWakeHook$11$1;->val$ctx:Landroid/content/Context;

    iput-object p3, p0, Lcom/eta/carwake/CarWakeHook$11$1;->val$self:Landroid/content/ServiceConnection;

    iput-object p1, p0, Lcom/eta/carwake/CarWakeHook$11$1;->this$0:Lcom/eta/carwake/CarWakeHook$11;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 683
    :try_start_0
    iget-object v0, p0, Lcom/eta/carwake/CarWakeHook$11$1;->val$ctx:Landroid/content/Context;

    iget-object v1, p0, Lcom/eta/carwake/CarWakeHook$11$1;->val$self:Landroid/content/ServiceConnection;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 684
    :goto_0
    return-void
.end method
