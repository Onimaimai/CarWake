.class public final synthetic Lcom/eta/carwake/SettingsActivity$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/eta/carwake/SettingsActivity$HyperSwitch$OnChangedListener;


# instance fields
.field public final synthetic f$0:Lcom/eta/carwake/SettingsActivity;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/eta/carwake/SettingsActivity;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/eta/carwake/SettingsActivity$$ExternalSyntheticLambda0;->f$0:Lcom/eta/carwake/SettingsActivity;

    iput-object p2, p0, Lcom/eta/carwake/SettingsActivity$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onChanged(Z)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/eta/carwake/SettingsActivity$$ExternalSyntheticLambda0;->f$0:Lcom/eta/carwake/SettingsActivity;

    iget-object v1, p0, Lcom/eta/carwake/SettingsActivity$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lcom/eta/carwake/SettingsActivity;->lambda$addPlainSwitchRow$0$com-eta-carwake-SettingsActivity(Ljava/lang/String;Z)V

    return-void
.end method
