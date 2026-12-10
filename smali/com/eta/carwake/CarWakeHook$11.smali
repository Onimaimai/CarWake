.class Lcom/eta/carwake/CarWakeHook$11;
.super Ljava/lang/Object;
.source "CarWakeHook.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eta/carwake/CarWakeHook;->startMusicService(Landroid/content/Context;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 675
    iput-object p1, p0, Lcom/eta/carwake/CarWakeHook$11;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 2

    .line 678
    invoke-static {}, Lcom/eta/carwake/CarWakeHook;->access$500()Landroid/os/Handler;

    move-result-object p1

    .line 679
    if-eqz p1, :cond_0

    .line 680
    nop

    .line 681
    new-instance p2, Lcom/eta/carwake/CarWakeHook$11$1;

    iget-object v0, p0, Lcom/eta/carwake/CarWakeHook$11;->val$ctx:Landroid/content/Context;

    invoke-direct {p2, p0, v0, p0}, Lcom/eta/carwake/CarWakeHook$11$1;-><init>(Lcom/eta/carwake/CarWakeHook$11;Landroid/content/Context;Landroid/content/ServiceConnection;)V

    const-wide/16 v0, 0x4e20

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 687
    :cond_0
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 0

    .line 688
    return-void
.end method
