.class Lcom/eta/carwake/CarWakeHook$18;
.super Landroid/media/AudioManager$AudioPlaybackCallback;
.source "CarWakeHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eta/carwake/CarWakeHook;->ensurePlaybackWatch(Landroid/content/Context;Landroid/media/AudioManager;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$selfUid:I


# direct methods
.method constructor <init>(I)V
    .locals 0

    .line 1311
    iput p1, p0, Lcom/eta/carwake/CarWakeHook$18;->val$selfUid:I

    invoke-direct {p0}, Landroid/media/AudioManager$AudioPlaybackCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onPlaybackConfigChanged(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/media/AudioPlaybackConfiguration;",
            ">;)V"
        }
    .end annotation

    .line 1314
    nop

    .line 1316
    const/4 v0, 0x0

    :try_start_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/AudioPlaybackConfiguration;

    .line 1317
    invoke-virtual {v1}, Landroid/media/AudioPlaybackConfiguration;->isActive()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 1318
    :cond_0
    invoke-virtual {v1}, Landroid/media/AudioPlaybackConfiguration;->getClientUid()I

    move-result v1

    .line 1319
    iget v2, p0, Lcom/eta/carwake/CarWakeHook$18;->val$selfUid:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eq v1, v2, :cond_1

    const/4 p1, 0x1

    move v0, p1

    goto :goto_1

    .line 1320
    :cond_1
    goto :goto_0

    .line 1322
    :cond_2
    :goto_1
    goto :goto_2

    .line 1321
    :catchall_0
    move-exception p1

    .line 1323
    :goto_2
    invoke-static {v0}, Lcom/eta/carwake/CarWakeHook;->access$2102(Z)Z

    .line 1324
    return-void
.end method
