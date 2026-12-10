.class public final synthetic Lcom/eta/carwake/SettingsActivity$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# instance fields
.field public final synthetic f$0:Lcom/eta/carwake/SettingsActivity;

.field public final synthetic f$1:Landroid/widget/EditText;


# direct methods
.method public synthetic constructor <init>(Lcom/eta/carwake/SettingsActivity;Landroid/widget/EditText;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/eta/carwake/SettingsActivity$$ExternalSyntheticLambda10;->f$0:Lcom/eta/carwake/SettingsActivity;

    iput-object p2, p0, Lcom/eta/carwake/SettingsActivity$$ExternalSyntheticLambda10;->f$1:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/eta/carwake/SettingsActivity$$ExternalSyntheticLambda10;->f$0:Lcom/eta/carwake/SettingsActivity;

    iget-object v1, p0, Lcom/eta/carwake/SettingsActivity$$ExternalSyntheticLambda10;->f$1:Landroid/widget/EditText;

    invoke-virtual {v0, v1, p1, p2, p3}, Lcom/eta/carwake/SettingsActivity;->lambda$onCreate$4$com-eta-carwake-SettingsActivity(Landroid/widget/EditText;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method
