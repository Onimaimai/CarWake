.class Lcom/eta/carwake/SettingsActivity$HyperSwitch$2;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eta/carwake/SettingsActivity$HyperSwitch;->setCheckedAnimated(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/eta/carwake/SettingsActivity$HyperSwitch;


# direct methods
.method constructor <init>(Lcom/eta/carwake/SettingsActivity$HyperSwitch;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 821
    iput-object p1, p0, Lcom/eta/carwake/SettingsActivity$HyperSwitch$2;->this$0:Lcom/eta/carwake/SettingsActivity$HyperSwitch;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 824
    iget-object v0, p0, Lcom/eta/carwake/SettingsActivity$HyperSwitch$2;->this$0:Lcom/eta/carwake/SettingsActivity$HyperSwitch;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-static {v0, p1}, Lcom/eta/carwake/SettingsActivity$HyperSwitch;->access$1102(Lcom/eta/carwake/SettingsActivity$HyperSwitch;F)F

    .line 825
    iget-object p1, p0, Lcom/eta/carwake/SettingsActivity$HyperSwitch$2;->this$0:Lcom/eta/carwake/SettingsActivity$HyperSwitch;

    invoke-virtual {p1}, Lcom/eta/carwake/SettingsActivity$HyperSwitch;->invalidate()V

    .line 826
    return-void
.end method
