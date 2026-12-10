.class public final synthetic Lcom/eta/carwake/SettingsActivity$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/eta/carwake/SettingsActivity;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/eta/carwake/SettingsActivity;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/eta/carwake/SettingsActivity$$ExternalSyntheticLambda3;->f$0:Lcom/eta/carwake/SettingsActivity;

    iput p2, p0, Lcom/eta/carwake/SettingsActivity$$ExternalSyntheticLambda3;->f$1:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/eta/carwake/SettingsActivity$$ExternalSyntheticLambda3;->f$0:Lcom/eta/carwake/SettingsActivity;

    iget v1, p0, Lcom/eta/carwake/SettingsActivity$$ExternalSyntheticLambda3;->f$1:I

    invoke-virtual {v0, v1, p1}, Lcom/eta/carwake/SettingsActivity;->lambda$rebuildQueueCard$1$com-eta-carwake-SettingsActivity(ILandroid/view/View;)V

    return-void
.end method
