.class Lcom/eta/carwake/SettingsActivity$3;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eta/carwake/SettingsActivity;->dropAt(Landroid/view/View;IF)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/eta/carwake/SettingsActivity;


# direct methods
.method constructor <init>(Lcom/eta/carwake/SettingsActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 485
    iput-object p1, p0, Lcom/eta/carwake/SettingsActivity$3;->this$0:Lcom/eta/carwake/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 488
    iget-object v0, p0, Lcom/eta/carwake/SettingsActivity$3;->this$0:Lcom/eta/carwake/SettingsActivity;

    invoke-static {v0}, Lcom/eta/carwake/SettingsActivity;->access$1000(Lcom/eta/carwake/SettingsActivity;)V

    .line 489
    return-void
.end method
