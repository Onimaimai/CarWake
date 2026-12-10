.class Lcom/eta/carwake/CarWakeHook$14;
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


# direct methods
.method constructor <init>(Ljava/lang/ClassLoader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 981
    iput-object p1, p0, Lcom/eta/carwake/CarWakeHook$14;->val$fcl:Ljava/lang/ClassLoader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 984
    iget-object v0, p0, Lcom/eta/carwake/CarWakeHook$14;->val$fcl:Ljava/lang/ClassLoader;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/eta/carwake/CarWakeHook;->access$1900(Ljava/lang/ClassLoader;I)V

    .line 985
    return-void
.end method
