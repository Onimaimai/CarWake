.class Lcom/eta/carwake/CarWakeHook$10;
.super Ljava/lang/Object;
.source "CarWakeHook.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eta/carwake/CarWakeHook;->playWithRetry(Landroid/content/Context;Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$h:Landroid/os/Handler;

.field final synthetic val$pkg:Ljava/lang/String;

.field final synthetic val$pos:I

.field final synthetic val$round:[I

.field final synthetic val$step:[Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;I[ILandroid/os/Handler;[Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 639
    iput-object p1, p0, Lcom/eta/carwake/CarWakeHook$10;->val$ctx:Landroid/content/Context;

    iput-object p2, p0, Lcom/eta/carwake/CarWakeHook$10;->val$pkg:Ljava/lang/String;

    iput p3, p0, Lcom/eta/carwake/CarWakeHook$10;->val$pos:I

    iput-object p4, p0, Lcom/eta/carwake/CarWakeHook$10;->val$round:[I

    iput-object p5, p0, Lcom/eta/carwake/CarWakeHook$10;->val$h:Landroid/os/Handler;

    iput-object p6, p0, Lcom/eta/carwake/CarWakeHook$10;->val$step:[Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 642
    iget-object v0, p0, Lcom/eta/carwake/CarWakeHook$10;->val$ctx:Landroid/content/Context;

    iget-object v1, p0, Lcom/eta/carwake/CarWakeHook$10;->val$pkg:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/eta/carwake/CarWakeHook;->access$1200(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    .line 643
    const/4 v1, 0x3

    const-string v2, "CarWake: queue step "

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-ne v0, v1, :cond_0

    .line 644
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/eta/carwake/CarWakeHook$10;->val$pos:I

    add-int/2addr v1, v3

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": playing after "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/eta/carwake/CarWakeHook$10;->val$round:[I

    aget v1, v1, v4

    mul-int/lit8 v1, v1, 0x2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "s ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/eta/carwake/CarWakeHook$10;->val$pkg:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 646
    return-void

    .line 648
    :cond_0
    iget-object v1, p0, Lcom/eta/carwake/CarWakeHook$10;->val$round:[I

    aget v1, v1, v4

    const/16 v5, 0xf

    if-lt v1, v5, :cond_1

    .line 649
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/eta/carwake/CarWakeHook$10;->val$pos:I

    add-int/2addr v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ": still not playing (st="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", pkg="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/eta/carwake/CarWakeHook$10;->val$pkg:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "), give up"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 651
    return-void

    .line 653
    :cond_1
    iget-object v0, p0, Lcom/eta/carwake/CarWakeHook$10;->val$round:[I

    aget v0, v0, v4

    if-lez v0, :cond_2

    .line 654
    iget-object v0, p0, Lcom/eta/carwake/CarWakeHook$10;->val$ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/eta/carwake/CarWakeHook;->access$1300(Landroid/content/Context;)V

    .line 655
    iget-object v0, p0, Lcom/eta/carwake/CarWakeHook$10;->val$pkg:Ljava/lang/String;

    if-eqz v0, :cond_2

    .line 656
    iget-object v0, p0, Lcom/eta/carwake/CarWakeHook$10;->val$ctx:Landroid/content/Context;

    iget-object v1, p0, Lcom/eta/carwake/CarWakeHook$10;->val$pkg:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/eta/carwake/CarWakeHook;->access$1400(Landroid/content/Context;Ljava/lang/String;)V

    .line 657
    iget-object v0, p0, Lcom/eta/carwake/CarWakeHook$10;->val$round:[I

    aget v0, v0, v4

    if-ne v0, v3, :cond_2

    iget-object v0, p0, Lcom/eta/carwake/CarWakeHook$10;->val$ctx:Landroid/content/Context;

    iget-object v1, p0, Lcom/eta/carwake/CarWakeHook$10;->val$pkg:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/eta/carwake/CarWakeHook;->access$1500(Landroid/content/Context;Ljava/lang/String;)V

    .line 660
    :cond_2
    iget-object v0, p0, Lcom/eta/carwake/CarWakeHook$10;->val$round:[I

    aget v1, v0, v4

    add-int/2addr v1, v3

    aput v1, v0, v4

    .line 661
    iget-object v0, p0, Lcom/eta/carwake/CarWakeHook$10;->val$h:Landroid/os/Handler;

    iget-object v1, p0, Lcom/eta/carwake/CarWakeHook$10;->val$step:[Ljava/lang/Runnable;

    aget-object v1, v1, v4

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 662
    return-void
.end method
