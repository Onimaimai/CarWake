.class Lcom/eta/carwake/CarWakeHook$13;
.super Ljava/lang/Object;
.source "CarWakeHook.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eta/carwake/CarWakeHook;->runStartupAction(Ljava/lang/ClassLoader;Landroid/content/Context;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$fcl:Ljava/lang/ClassLoader;

.field final synthetic val$fctx:Landroid/content/Context;

.field final synthetic val$fpos:I


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/ClassLoader;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 938
    iput-object p1, p0, Lcom/eta/carwake/CarWakeHook$13;->val$fctx:Landroid/content/Context;

    iput-object p2, p0, Lcom/eta/carwake/CarWakeHook$13;->val$fcl:Ljava/lang/ClassLoader;

    iput p3, p0, Lcom/eta/carwake/CarWakeHook$13;->val$fpos:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 941
    invoke-static {}, Lcom/eta/carwake/CarWakeHook;->access$000()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/eta/carwake/CarWakeHook;->access$000()Landroid/content/Context;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/eta/carwake/CarWakeHook$13;->val$fctx:Landroid/content/Context;

    :goto_0
    invoke-static {v0}, Lcom/eta/carwake/CarWakeHook;->access$1300(Landroid/content/Context;)V

    .line 942
    iget-object v0, p0, Lcom/eta/carwake/CarWakeHook$13;->val$fcl:Ljava/lang/ClassLoader;

    iget-object v1, p0, Lcom/eta/carwake/CarWakeHook$13;->val$fctx:Landroid/content/Context;

    iget v2, p0, Lcom/eta/carwake/CarWakeHook$13;->val$fpos:I

    invoke-static {v0, v1, v2}, Lcom/eta/carwake/CarWakeHook;->access$1800(Ljava/lang/ClassLoader;Landroid/content/Context;I)V

    .line 943
    return-void
.end method
