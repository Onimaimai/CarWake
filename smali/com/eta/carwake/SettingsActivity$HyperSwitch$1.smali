.class Lcom/eta/carwake/SettingsActivity$HyperSwitch$1;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eta/carwake/SettingsActivity$HyperSwitch;-><init>(Landroid/content/Context;Z)V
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

    .line 792
    iput-object p1, p0, Lcom/eta/carwake/SettingsActivity$HyperSwitch$1;->this$0:Lcom/eta/carwake/SettingsActivity$HyperSwitch;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 795
    iget-object p1, p0, Lcom/eta/carwake/SettingsActivity$HyperSwitch$1;->this$0:Lcom/eta/carwake/SettingsActivity$HyperSwitch;

    invoke-virtual {p1}, Lcom/eta/carwake/SettingsActivity$HyperSwitch;->toggle()V

    .line 796
    return-void
.end method
