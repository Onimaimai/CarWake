.class public Lcom/eta/carwake/SettingsActivity;
.super Landroid/app/Activity;
.source "SettingsActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/eta/carwake/SettingsActivity$HyperSwitch;
    }
.end annotation


# static fields
.field private static final C_ACCENT:I = -0xcb7b01

.field private static final C_BG:I = -0x80807

.field private static final C_CARD:I = -0x1

.field private static final C_DIVIDER:I = -0xf0f0d

.field private static final C_TEXT:I = -0xe5e5e2

.field private static final C_TEXT_2:I = -0x75756d

.field private static final C_TRACK_OFF:I = -0x1a1a16

.field private static final DRAG_ALPHA:F = 0.92f

.field public static final ITEM_ON_PREFIX:Ljava/lang/String; = "item_on_"

.field public static final KEY_AUTO_OPEN:Ljava/lang/String; = "auto_open_music"

.field public static final KEY_ITEM_DELAY:Ljava/lang/String; = "item_gap_sec"

.field public static final KEY_ITEM_HOME_ON:Ljava/lang/String; = "item_home_on"

.field public static final KEY_ITEM_MUSIC_ON:Ljava/lang/String; = "item_music_on"

.field public static final KEY_ITEM_NAV_ON:Ljava/lang/String; = "item_nav_on"

.field public static final KEY_ITEM_PLAY_ON:Ljava/lang/String; = "item_play_on"

.field public static final KEY_KILL_ON_DISCONNECT:Ljava/lang/String; = "kill_music_app_on_disconnect"

.field public static final KEY_NAV_OPEN:Ljava/lang/String; = "auto_open_nav"

.field public static final KEY_PAUSE_ON_DISCONNECT:Ljava/lang/String; = "pause_music_on_disconnect"

.field public static final KEY_QUEUE_ITEMS:Ljava/lang/String; = "queue_items"

.field public static final KEY_QUEUE_ORDER:Ljava/lang/String; = "queue_order"

.field public static final KEY_RETURN_HOME:Ljava/lang/String; = "return_home_after_open"

.field public static final KEY_VOICE_WAKE:Ljava/lang/String; = "voice_wake_car_xiaoai"

.field public static final PREFS:Ljava/lang/String; = "carwake_config"


# instance fields
.field private cardQueue:Landroid/widget/LinearLayout;

.field private dragLastDelta:F

.field private dragOrigTransY:F

.field private dragRow:Landroid/view/View;

.field private dragRowH:I

.field private dragStartY:F

.field private gapInputRef:Landroid/widget/EditText;

.field private hasShifted:Z

.field private queue:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final rowViews:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private sp:Landroid/content/SharedPreferences;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 69
    const/4 v0, 0x1

    iput v0, p0, Lcom/eta/carwake/SettingsActivity;->dragRowH:I

    .line 71
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/eta/carwake/SettingsActivity;->rowViews:Ljava/util/List;

    .line 443
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/eta/carwake/SettingsActivity;->hasShifted:Z

    return-void
.end method

.method static synthetic access$002(Lcom/eta/carwake/SettingsActivity;Landroid/view/View;)Landroid/view/View;
    .locals 0

    .line 29
    iput-object p1, p0, Lcom/eta/carwake/SettingsActivity;->dragRow:Landroid/view/View;

    return-object p1
.end method

.method static synthetic access$100(Lcom/eta/carwake/SettingsActivity;)F
    .locals 0

    .line 29
    iget p0, p0, Lcom/eta/carwake/SettingsActivity;->dragStartY:F

    return p0
.end method

.method static synthetic access$1000(Lcom/eta/carwake/SettingsActivity;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Lcom/eta/carwake/SettingsActivity;->resetShift()V

    return-void
.end method

.method static synthetic access$102(Lcom/eta/carwake/SettingsActivity;F)F
    .locals 0

    .line 29
    iput p1, p0, Lcom/eta/carwake/SettingsActivity;->dragStartY:F

    return p1
.end method

.method static synthetic access$200(Lcom/eta/carwake/SettingsActivity;)F
    .locals 0

    .line 29
    iget p0, p0, Lcom/eta/carwake/SettingsActivity;->dragOrigTransY:F

    return p0
.end method

.method static synthetic access$202(Lcom/eta/carwake/SettingsActivity;F)F
    .locals 0

    .line 29
    iput p1, p0, Lcom/eta/carwake/SettingsActivity;->dragOrigTransY:F

    return p1
.end method

.method static synthetic access$300(Lcom/eta/carwake/SettingsActivity;)F
    .locals 0

    .line 29
    iget p0, p0, Lcom/eta/carwake/SettingsActivity;->dragLastDelta:F

    return p0
.end method

.method static synthetic access$302(Lcom/eta/carwake/SettingsActivity;F)F
    .locals 0

    .line 29
    iput p1, p0, Lcom/eta/carwake/SettingsActivity;->dragLastDelta:F

    return p1
.end method

.method static synthetic access$400(Lcom/eta/carwake/SettingsActivity;)Ljava/util/List;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/eta/carwake/SettingsActivity;->rowViews:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$502(Lcom/eta/carwake/SettingsActivity;I)I
    .locals 0

    .line 29
    iput p1, p0, Lcom/eta/carwake/SettingsActivity;->dragRowH:I

    return p1
.end method

.method static synthetic access$600(Lcom/eta/carwake/SettingsActivity;I)I
    .locals 0

    .line 29
    invoke-direct {p0, p1}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$700(Lcom/eta/carwake/SettingsActivity;Landroid/view/View;IF)V
    .locals 0

    .line 29
    invoke-direct {p0, p1, p2, p3}, Lcom/eta/carwake/SettingsActivity;->shiftOthers(Landroid/view/View;IF)V

    return-void
.end method

.method static synthetic access$800(Lcom/eta/carwake/SettingsActivity;Landroid/view/View;IF)V
    .locals 0

    .line 29
    invoke-direct {p0, p1, p2, p3}, Lcom/eta/carwake/SettingsActivity;->dropAt(Landroid/view/View;IF)V

    return-void
.end method

.method static synthetic access$900(Lcom/eta/carwake/SettingsActivity;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Lcom/eta/carwake/SettingsActivity;->rebuildQueueCard()V

    return-void
.end method

.method private addDivider(Landroid/widget/LinearLayout;)V
    .locals 5

    .line 615
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 616
    const v1, -0xf0f0d

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 617
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 619
    const/16 v2, 0x12

    invoke-direct {p0, v2}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v3

    const/4 v4, 0x0

    invoke-direct {p0, v2}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v2

    invoke-virtual {v1, v3, v4, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 620
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 621
    return-void
.end method

.method private addItem(Ljava/lang/String;)V
    .locals 3

    .line 568
    iget-object v0, p0, Lcom/eta/carwake/SettingsActivity;->queue:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 569
    invoke-direct {p0}, Lcom/eta/carwake/SettingsActivity;->normalizeOnKeys()V

    .line 570
    iget-object p1, p0, Lcom/eta/carwake/SettingsActivity;->sp:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "item_on_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/eta/carwake/SettingsActivity;->queue:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 571
    invoke-direct {p0}, Lcom/eta/carwake/SettingsActivity;->saveQueue()V

    .line 572
    invoke-direct {p0}, Lcom/eta/carwake/SettingsActivity;->rebuildQueueCard()V

    .line 573
    const-string p1, "\u5df2\u6dfb\u52a0"

    invoke-direct {p0, p1}, Lcom/eta/carwake/SettingsActivity;->toast(Ljava/lang/String;)V

    .line 574
    return-void
.end method

.method private addPlainSwitchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 6

    .line 625
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 626
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 627
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 628
    const/16 v2, 0x12

    invoke-direct {p0, v2}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v2

    const/16 v3, 0xc

    invoke-direct {p0, v3}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v3}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v3}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v3

    invoke-virtual {v0, v2, v4, v5, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 629
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 630
    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 631
    const/high16 p2, 0x41880000    # 17.0f

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 632
    const p2, -0xe5e5e2

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 633
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, -0x2

    invoke-direct {p2, v1, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 635
    invoke-direct {p0}, Lcom/eta/carwake/SettingsActivity;->makeSwitch()Lcom/eta/carwake/SettingsActivity$HyperSwitch;

    move-result-object p2

    .line 636
    iget-object v1, p0, Lcom/eta/carwake/SettingsActivity;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v1, p3, p4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p4

    invoke-virtual {p2, p4}, Lcom/eta/carwake/SettingsActivity$HyperSwitch;->setCheckedSilently(Z)V

    .line 637
    new-instance p4, Lcom/eta/carwake/SettingsActivity$$ExternalSyntheticLambda0;

    invoke-direct {p4, p0, p3}, Lcom/eta/carwake/SettingsActivity$$ExternalSyntheticLambda0;-><init>(Lcom/eta/carwake/SettingsActivity;Ljava/lang/String;)V

    invoke-virtual {p2, p4}, Lcom/eta/carwake/SettingsActivity$HyperSwitch;->setOnChangedListener(Lcom/eta/carwake/SettingsActivity$HyperSwitch$OnChangedListener;)V

    .line 641
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p3, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 643
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 644
    return-void
.end method

.method private addSectionLabel(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .locals 4

    .line 593
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 594
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 595
    const/high16 p2, 0x41500000    # 13.0f

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 596
    const p2, -0x75756d

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 597
    const/4 p2, 0x6

    invoke-direct {p0, p2}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v1

    const/16 v2, 0x12

    invoke-direct {p0, v2}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, p2}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result p2

    const/16 v3, 0x8

    invoke-direct {p0, v3}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v3

    invoke-virtual {v0, v1, v2, p2, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 598
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 599
    return-void
.end method

.method private animateTo(Landroid/view/View;F)V
    .locals 2

    .line 456
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0x96

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance p2, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {p2}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    .line 457
    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 458
    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 459
    return-void
.end method

.method private attachDrag(Landroid/view/View;Landroid/view/View;I)V
    .locals 1

    .line 350
    new-instance v0, Lcom/eta/carwake/SettingsActivity$1;

    invoke-direct {v0, p0, p1, p3}, Lcom/eta/carwake/SettingsActivity$1;-><init>(Lcom/eta/carwake/SettingsActivity;Landroid/view/View;I)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 411
    return-void
.end method

.method private card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;
    .locals 5

    .line 602
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 603
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 604
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 605
    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 606
    const/16 v3, 0x12

    invoke-direct {p0, v3}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 607
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 608
    const/4 v1, 0x2

    invoke-direct {p0, v1}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v1}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v1

    const/4 v4, 0x0

    invoke-virtual {v0, v4, v3, v4, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 609
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 611
    return-object v0
.end method

.method private dp(I)I
    .locals 1

    .line 887
    int-to-float p1, p1

    invoke-virtual {p0}, Lcom/eta/carwake/SettingsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private dropAt(Landroid/view/View;IF)V
    .locals 3

    .line 464
    int-to-float v0, p2

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v1

    const/4 v2, 0x1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v1, v1

    div-float/2addr p3, v1

    add-float/2addr v0, p3

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p3

    .line 465
    const/4 v0, 0x0

    if-gez p3, :cond_0

    move p3, v0

    .line 466
    :cond_0
    iget-object v1, p0, Lcom/eta/carwake/SettingsActivity;->queue:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, v2

    if-le p3, v1, :cond_1

    iget-object p3, p0, Lcom/eta/carwake/SettingsActivity;->queue:Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p3

    sub-int/2addr p3, v2

    .line 467
    :cond_1
    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/view/View;->setTranslationY(F)V

    .line 468
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p1, v1}, Landroid/view/View;->setAlpha(F)V

    .line 470
    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 471
    if-eq p3, p2, :cond_2

    .line 472
    invoke-direct {p0, p2, p3}, Lcom/eta/carwake/SettingsActivity;->moveQueueItem(II)V

    .line 476
    iget-object p1, p0, Lcom/eta/carwake/SettingsActivity;->cardQueue:Landroid/widget/LinearLayout;

    new-instance p2, Lcom/eta/carwake/SettingsActivity$2;

    invoke-direct {p2, p0}, Lcom/eta/carwake/SettingsActivity$2;-><init>(Lcom/eta/carwake/SettingsActivity;)V

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z

    .line 482
    const-string p1, "\u5df2\u4fdd\u5b58"

    invoke-direct {p0, p1}, Lcom/eta/carwake/SettingsActivity;->toast(Ljava/lang/String;)V

    goto :goto_0

    .line 485
    :cond_2
    iget-object p1, p0, Lcom/eta/carwake/SettingsActivity;->cardQueue:Landroid/widget/LinearLayout;

    new-instance p2, Lcom/eta/carwake/SettingsActivity$3;

    invoke-direct {p2, p0}, Lcom/eta/carwake/SettingsActivity$3;-><init>(Lcom/eta/carwake/SettingsActivity;)V

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z

    .line 492
    :goto_0
    iput-boolean v0, p0, Lcom/eta/carwake/SettingsActivity;->hasShifted:Z

    .line 493
    iput-object v1, p0, Lcom/eta/carwake/SettingsActivity;->dragRow:Landroid/view/View;

    .line 494
    return-void
.end method

.method private focusedInput()Landroid/widget/EditText;
    .locals 2

    .line 723
    invoke-virtual {p0}, Lcom/eta/carwake/SettingsActivity;->getCurrentFocus()Landroid/view/View;

    move-result-object v0

    .line 724
    instance-of v1, v0, Landroid/widget/EditText;

    if-nez v1, :cond_0

    .line 725
    invoke-virtual {p0}, Lcom/eta/carwake/SettingsActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 726
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->findFocus()Landroid/view/View;

    move-result-object v0

    .line 728
    :cond_0
    instance-of v1, v0, Landroid/widget/EditText;

    if-eqz v1, :cond_1

    check-cast v0, Landroid/widget/EditText;

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method private hideInput(Landroid/widget/EditText;)V
    .locals 2

    .line 746
    if-nez p1, :cond_0

    return-void

    .line 747
    :cond_0
    invoke-virtual {p1}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    .line 748
    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/eta/carwake/SettingsActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 749
    invoke-virtual {p0}, Lcom/eta/carwake/SettingsActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    .line 751
    :cond_1
    invoke-virtual {p1}, Landroid/widget/EditText;->clearFocus()V

    .line 752
    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/widget/EditText;->setCursorVisible(Z)V

    .line 754
    :try_start_0
    const-string p1, "input_method"

    .line 756
    invoke-virtual {p0, p1}, Lcom/eta/carwake/SettingsActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    .line 757
    if-eqz p1, :cond_2

    if-eqz v0, :cond_2

    invoke-virtual {p1, v0, v1}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 759
    :cond_2
    goto :goto_0

    .line 758
    :catchall_0
    move-exception p1

    .line 760
    :goto_0
    return-void
.end method

.method private hideInputIfTouchOutside(Landroid/view/MotionEvent;)V
    .locals 3

    .line 733
    invoke-direct {p0}, Lcom/eta/carwake/SettingsActivity;->focusedInput()Landroid/widget/EditText;

    move-result-object v0

    .line 734
    if-nez v0, :cond_0

    return-void

    .line 735
    :cond_0
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 736
    nop

    .line 737
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 738
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    float-to-int v2, v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    float-to-int p1, p1

    invoke-virtual {v1, v2, p1}, Landroid/graphics/Rect;->contains(II)Z

    move-result p1

    goto :goto_0

    .line 737
    :cond_1
    const/4 p1, 0x0

    .line 740
    :goto_0
    if-eqz p1, :cond_2

    return-void

    .line 741
    :cond_2
    invoke-direct {p0, v0}, Lcom/eta/carwake/SettingsActivity;->hideInput(Landroid/widget/EditText;)V

    .line 742
    return-void
.end method

.method private itemDefOn(Ljava/lang/String;)Z
    .locals 3

    .line 513
    const-string v0, "music"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object p1, p0, Lcom/eta/carwake/SettingsActivity;->sp:Landroid/content/SharedPreferences;

    const-string v0, "auto_open_music"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    return p1

    .line 514
    :cond_0
    const-string v0, "nav"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    iget-object p1, p0, Lcom/eta/carwake/SettingsActivity;->sp:Landroid/content/SharedPreferences;

    const-string v0, "auto_open_nav"

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    return p1

    .line 515
    :cond_1
    const-string v0, "play"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    return v1

    .line 516
    :cond_2
    const-string v0, "prev"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    return v1

    .line 517
    :cond_3
    const-string v0, "next"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    return v1

    .line 518
    :cond_4
    iget-object p1, p0, Lcom/eta/carwake/SettingsActivity;->sp:Landroid/content/SharedPreferences;

    const-string v0, "return_home_after_open"

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    return p1
.end method

.method private itemOnKey(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 506
    const-string v0, "music"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "item_music_on"

    return-object p1

    .line 507
    :cond_0
    const-string v0, "nav"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p1, "item_nav_on"

    return-object p1

    .line 508
    :cond_1
    const-string v0, "play"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, "item_play_on"

    return-object p1

    .line 509
    :cond_2
    const-string p1, "item_home_on"

    return-object p1
.end method

.method private itemTitle(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 497
    const-string v0, "music"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "\u97f3\u4e50\u8f6f\u4ef6"

    return-object p1

    .line 498
    :cond_0
    const-string v0, "nav"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p1, "\u5bfc\u822a\u8f6f\u4ef6"

    return-object p1

    .line 499
    :cond_1
    const-string v0, "play"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p1, "\u64ad\u653e\u97f3\u4e50"

    return-object p1

    .line 500
    :cond_2
    const-string v0, "prev"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string p1, "\u4e0a\u4e00\u9996"

    return-object p1

    .line 501
    :cond_3
    const-string v0, "next"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    const-string p1, "\u4e0b\u4e00\u9996"

    return-object p1

    .line 502
    :cond_4
    const-string p1, "\u8fd4\u56de\u4e3b\u9875"

    return-object p1
.end method

.method static synthetic lambda$onCreate$3(Landroid/widget/EditText;Landroid/view/View;)V
    .locals 0

    .line 173
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Landroid/widget/EditText;->setCursorVisible(Z)V

    return-void
.end method

.method private loadQueue()Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 227
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 228
    iget-object v1, p0, Lcom/eta/carwake/SettingsActivity;->sp:Landroid/content/SharedPreferences;

    const-string v2, "queue_items"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 229
    const/4 v2, 0x0

    const-string v4, ","

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_2

    .line 230
    invoke-virtual {v1, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v3, v1

    :goto_0
    if-ge v2, v3, :cond_1

    aget-object v4, v1, v2

    .line 231
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 232
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_0

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 230
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 234
    :cond_1
    return-object v0

    .line 237
    :cond_2
    iget-object v1, p0, Lcom/eta/carwake/SettingsActivity;->sp:Landroid/content/SharedPreferences;

    const-string v5, "queue_order"

    invoke-interface {v1, v5, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 238
    if-eqz v1, :cond_4

    .line 239
    invoke-virtual {v1, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v3, v1

    :goto_1
    if-ge v2, v3, :cond_5

    aget-object v4, v1, v2

    .line 240
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 241
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_3

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 239
    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 244
    :cond_4
    const-string v1, "music"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 245
    const-string v1, "nav"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 246
    const-string v1, "home"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 248
    :cond_5
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 249
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 250
    iget-object v4, p0, Lcom/eta/carwake/SettingsActivity;->sp:Landroid/content/SharedPreferences;

    invoke-direct {p0, v3}, Lcom/eta/carwake/SettingsActivity;->itemOnKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v3}, Lcom/eta/carwake/SettingsActivity;->itemDefOn(Ljava/lang/String;)Z

    move-result v6

    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 251
    :cond_6
    goto :goto_2

    .line 252
    :cond_7
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_8

    goto :goto_3

    :cond_8
    move-object v0, v1

    :goto_3
    return-object v0
.end method

.method private makeHStepper(Ljava/lang/String;IIILjava/lang/String;)Landroid/widget/LinearLayout;
    .locals 16

    .line 649
    move-object/from16 v7, p0

    move/from16 v0, p2

    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 650
    const/4 v1, 0x0

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 651
    const/16 v2, 0x10

    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 652
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 653
    const v3, -0xd0d0b

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 654
    const/16 v3, 0x14

    invoke-direct {v7, v3}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 655
    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 656
    const/4 v2, 0x4

    invoke-direct {v7, v2}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v3

    const/4 v4, 0x3

    invoke-direct {v7, v4}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v5

    invoke-direct {v7, v2}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v2

    invoke-direct {v7, v4}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v4

    invoke-virtual {v8, v3, v5, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 658
    const/4 v2, 0x1

    new-array v9, v2, [I

    iget-object v2, v7, Lcom/eta/carwake/SettingsActivity;->sp:Landroid/content/SharedPreferences;

    move-object/from16 v10, p1

    invoke-interface {v2, v10, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    aput v2, v9, v1

    .line 659
    aget v2, v9, v1

    move/from16 v3, p3

    if-lt v2, v3, :cond_0

    aget v2, v9, v1

    move/from16 v11, p4

    if-le v2, v11, :cond_1

    goto :goto_0

    :cond_0
    move/from16 v11, p4

    :goto_0
    aput v0, v9, v1

    .line 661
    :cond_1
    new-instance v12, Landroid/widget/TextView;

    invoke-direct {v12, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 662
    const-string v0, "\u2212"

    invoke-virtual {v12, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 663
    const/high16 v0, 0x41a00000    # 20.0f

    invoke-virtual {v12, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 664
    const v0, -0xe5e5e2

    invoke-virtual {v12, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 665
    const/16 v2, 0x11

    invoke-virtual {v12, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 666
    const/16 v4, 0xc

    invoke-direct {v7, v4}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v5

    const/4 v6, 0x2

    invoke-direct {v7, v6}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v13

    invoke-direct {v7, v4}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v14

    invoke-direct {v7, v6}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v15

    invoke-virtual {v12, v5, v13, v14, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 667
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    invoke-direct {v5, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v12, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 670
    new-instance v14, Landroid/widget/TextView;

    invoke-direct {v14, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 671
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    aget v1, v9, v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v15, p5

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v14, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 672
    const/high16 v1, 0x41700000    # 15.0f

    invoke-virtual {v14, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 673
    invoke-virtual {v14, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 674
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v14, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 675
    invoke-virtual {v14, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 676
    const/16 v1, 0x2e

    invoke-direct {v7, v1}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v1

    invoke-virtual {v14, v1}, Landroid/widget/TextView;->setMinWidth(I)V

    .line 677
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v14, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 680
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 681
    const-string v1, "+"

    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 682
    const/high16 v1, 0x41980000    # 19.0f

    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 683
    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 684
    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 685
    invoke-direct {v7, v4}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v0

    invoke-direct {v7, v6}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v1

    invoke-direct {v7, v4}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v2

    invoke-direct {v7, v6}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v4

    invoke-virtual {v5, v0, v1, v2, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 686
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 689
    new-instance v13, Lcom/eta/carwake/SettingsActivity$$ExternalSyntheticLambda4;

    move-object v0, v13

    move-object/from16 v1, p0

    move-object v2, v9

    move/from16 v3, p3

    move-object v4, v14

    move-object v6, v5

    move-object/from16 v5, p5

    move-object v7, v6

    move-object/from16 v6, p1

    invoke-direct/range {v0 .. v6}, Lcom/eta/carwake/SettingsActivity$$ExternalSyntheticLambda4;-><init>(Lcom/eta/carwake/SettingsActivity;[IILandroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 697
    new-instance v12, Lcom/eta/carwake/SettingsActivity$$ExternalSyntheticLambda5;

    move-object v0, v12

    move/from16 v3, p4

    invoke-direct/range {v0 .. v6}, Lcom/eta/carwake/SettingsActivity$$ExternalSyntheticLambda5;-><init>(Lcom/eta/carwake/SettingsActivity;[IILandroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v7, v12}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 705
    return-object v8
.end method

.method private makeSwitch()Lcom/eta/carwake/SettingsActivity$HyperSwitch;
    .locals 2

    .line 709
    new-instance v0, Lcom/eta/carwake/SettingsActivity$HyperSwitch;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/eta/carwake/SettingsActivity$HyperSwitch;-><init>(Landroid/content/Context;Z)V

    return-object v0
.end method

.method private moveQueueItem(II)V
    .locals 3

    .line 558
    invoke-direct {p0}, Lcom/eta/carwake/SettingsActivity;->readOnVals()Ljava/util/List;

    move-result-object v0

    .line 559
    iget-object v1, p0, Lcom/eta/carwake/SettingsActivity;->queue:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 560
    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    .line 561
    iget-object v2, p0, Lcom/eta/carwake/SettingsActivity;->queue:Ljava/util/List;

    invoke-interface {v2, p2, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 562
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {v0, p2, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 563
    invoke-direct {p0, v0}, Lcom/eta/carwake/SettingsActivity;->writeOnVals(Ljava/util/List;)V

    .line 564
    invoke-direct {p0}, Lcom/eta/carwake/SettingsActivity;->saveQueue()V

    .line 565
    return-void
.end method

.method private normalizeOnKeys()V
    .locals 1

    .line 539
    invoke-direct {p0}, Lcom/eta/carwake/SettingsActivity;->readOnVals()Ljava/util/List;

    move-result-object v0

    .line 540
    invoke-direct {p0, v0}, Lcom/eta/carwake/SettingsActivity;->writeOnVals(Ljava/util/List;)V

    .line 541
    return-void
.end method

.method private readOnVals()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 523
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 524
    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lcom/eta/carwake/SettingsActivity;->queue:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 525
    iget-object v2, p0, Lcom/eta/carwake/SettingsActivity;->sp:Landroid/content/SharedPreferences;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "item_on_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/eta/carwake/SettingsActivity;->queue:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-direct {p0, v4}, Lcom/eta/carwake/SettingsActivity;->itemDefOn(Ljava/lang/String;)Z

    move-result v4

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 524
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 527
    :cond_0
    return-object v0
.end method

.method private rebuildQueueCard()V
    .locals 14

    .line 266
    iget-object v0, p0, Lcom/eta/carwake/SettingsActivity;->queue:Ljava/util/List;

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/eta/carwake/SettingsActivity;->loadQueue()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/eta/carwake/SettingsActivity;->queue:Ljava/util/List;

    .line 267
    :cond_0
    iget-object v0, p0, Lcom/eta/carwake/SettingsActivity;->cardQueue:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 268
    iget-object v0, p0, Lcom/eta/carwake/SettingsActivity;->rowViews:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 269
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v2, p0, Lcom/eta/carwake/SettingsActivity;->queue:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 270
    if-lez v1, :cond_1

    iget-object v2, p0, Lcom/eta/carwake/SettingsActivity;->cardQueue:Landroid/widget/LinearLayout;

    invoke-direct {p0, v2}, Lcom/eta/carwake/SettingsActivity;->addDivider(Landroid/widget/LinearLayout;)V

    .line 271
    :cond_1
    iget-object v2, p0, Lcom/eta/carwake/SettingsActivity;->queue:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 272
    nop

    .line 273
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 274
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 275
    const/16 v4, 0x10

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 276
    const/16 v4, 0x12

    invoke-direct {p0, v4}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v4

    const/16 v5, 0xa

    invoke-direct {p0, v5}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v6

    const/16 v7, 0xc

    invoke-direct {p0, v7}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v8

    invoke-direct {p0, v5}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v9

    invoke-virtual {v3, v4, v6, v8, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 279
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 280
    add-int/lit8 v6, v1, 0x1

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 281
    const/high16 v8, 0x41500000    # 13.0f

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 282
    sget-object v8, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 283
    const v8, -0xcb7b01

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 284
    new-instance v8, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v8}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 285
    const v9, -0x170d01

    invoke-virtual {v8, v9}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 286
    const/16 v9, 0xb

    invoke-direct {p0, v9}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v9

    int-to-float v9, v9

    invoke-virtual {v8, v9}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 287
    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 288
    const/16 v8, 0x11

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 289
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v10, 0x16

    invoke-direct {p0, v10}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v11

    invoke-direct {p0, v10}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v10

    invoke-direct {v9, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 291
    new-instance v4, Landroid/view/View;

    invoke-direct {v4, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 292
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v5}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v10

    const/4 v11, 0x1

    invoke-direct {v9, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 295
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 296
    invoke-direct {p0, v2}, Lcom/eta/carwake/SettingsActivity;->itemTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 297
    const/high16 v9, 0x41880000    # 17.0f

    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 298
    const v9, -0xe5e5e2

    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 299
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v12, -0x2

    invoke-direct {v9, v0, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 303
    invoke-direct {p0}, Lcom/eta/carwake/SettingsActivity;->makeSwitch()Lcom/eta/carwake/SettingsActivity$HyperSwitch;

    move-result-object v4

    .line 304
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "item_on_"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 305
    invoke-direct {p0, v2}, Lcom/eta/carwake/SettingsActivity;->itemDefOn(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/eta/carwake/SettingsActivity;->sp:Landroid/content/SharedPreferences;

    const-string v10, "queue_items"

    invoke-interface {v2, v10}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    goto :goto_1

    :cond_2
    move v11, v0

    .line 306
    :goto_1
    iget-object v2, p0, Lcom/eta/carwake/SettingsActivity;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v2, v9, v11}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v4, v2}, Lcom/eta/carwake/SettingsActivity$HyperSwitch;->setCheckedSilently(Z)V

    .line 307
    nop

    .line 308
    new-instance v2, Lcom/eta/carwake/SettingsActivity$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, v9}, Lcom/eta/carwake/SettingsActivity$$ExternalSyntheticLambda2;-><init>(Lcom/eta/carwake/SettingsActivity;Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Lcom/eta/carwake/SettingsActivity$HyperSwitch;->setOnChangedListener(Lcom/eta/carwake/SettingsActivity$HyperSwitch$OnChangedListener;)V

    .line 312
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 316
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 317
    const-string v4, "\u2715"

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 318
    const/high16 v4, 0x41700000    # 15.0f

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 319
    const v4, -0x75756d

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 320
    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 321
    invoke-direct {p0, v5}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v5

    const/16 v9, 0x8

    invoke-direct {p0, v9}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v10

    const/4 v11, 0x2

    invoke-direct {p0, v11}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v11

    invoke-direct {p0, v9}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v13

    invoke-virtual {v2, v5, v10, v11, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 322
    nop

    .line 323
    new-instance v5, Lcom/eta/carwake/SettingsActivity$$ExternalSyntheticLambda3;

    invoke-direct {v5, p0, v1}, Lcom/eta/carwake/SettingsActivity$$ExternalSyntheticLambda3;-><init>(Lcom/eta/carwake/SettingsActivity;I)V

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 327
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 331
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 332
    const-string v5, "\u2261"

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 333
    const/high16 v5, 0x41a00000    # 20.0f

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 334
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 335
    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 336
    invoke-direct {p0, v7}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v9}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v5

    const/4 v7, 0x4

    invoke-direct {p0, v7}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v7

    invoke-direct {p0, v9}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v8

    invoke-virtual {v2, v4, v5, v7, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 337
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 339
    invoke-direct {p0, v3, v2, v1}, Lcom/eta/carwake/SettingsActivity;->attachDrag(Landroid/view/View;Landroid/view/View;I)V

    .line 341
    iget-object v1, p0, Lcom/eta/carwake/SettingsActivity;->rowViews:Ljava/util/List;

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 342
    iget-object v1, p0, Lcom/eta/carwake/SettingsActivity;->cardQueue:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 269
    move v1, v6

    goto/16 :goto_0

    .line 344
    :cond_3
    return-void
.end method

.method private removeQueueItem(I)V
    .locals 2

    .line 548
    invoke-direct {p0}, Lcom/eta/carwake/SettingsActivity;->readOnVals()Ljava/util/List;

    move-result-object v0

    .line 549
    iget-object v1, p0, Lcom/eta/carwake/SettingsActivity;->queue:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 550
    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 551
    invoke-direct {p0, v0}, Lcom/eta/carwake/SettingsActivity;->writeOnVals(Ljava/util/List;)V

    .line 552
    invoke-direct {p0}, Lcom/eta/carwake/SettingsActivity;->saveQueue()V

    .line 553
    invoke-direct {p0}, Lcom/eta/carwake/SettingsActivity;->rebuildQueueCard()V

    .line 554
    return-void
.end method

.method private resetShift()V
    .locals 4

    .line 446
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v2, p0, Lcom/eta/carwake/SettingsActivity;->rowViews:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 447
    iget-object v2, p0, Lcom/eta/carwake/SettingsActivity;->rowViews:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    .line 448
    iget-object v3, p0, Lcom/eta/carwake/SettingsActivity;->dragRow:Landroid/view/View;

    if-ne v2, v3, :cond_0

    goto :goto_1

    .line 449
    :cond_0
    const/4 v3, 0x0

    invoke-direct {p0, v2, v3}, Lcom/eta/carwake/SettingsActivity;->animateTo(Landroid/view/View;F)V

    .line 446
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 451
    :cond_1
    iput-boolean v0, p0, Lcom/eta/carwake/SettingsActivity;->hasShifted:Z

    .line 452
    return-void
.end method

.method private saveGapFrom(Landroid/widget/EditText;)V
    .locals 2

    .line 770
    :try_start_0
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 773
    goto :goto_0

    .line 771
    :catch_0
    move-exception v0

    .line 772
    const/4 v0, 0x4

    .line 774
    :goto_0
    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    move v0, v1

    .line 775
    :cond_0
    const/16 v1, 0x3c

    if-le v0, v1, :cond_1

    move v0, v1

    .line 776
    :cond_1
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 777
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/EditText;->setTag(Ljava/lang/Object;)V

    .line 778
    iget-object p1, p0, Lcom/eta/carwake/SettingsActivity;->sp:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v1, "item_gap_sec"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 779
    return-void
.end method

.method private saveQueue()V
    .locals 3

    .line 256
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 257
    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lcom/eta/carwake/SettingsActivity;->queue:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 258
    if-lez v1, :cond_0

    const/16 v2, 0x2c

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 259
    :cond_0
    iget-object v2, p0, Lcom/eta/carwake/SettingsActivity;->queue:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 257
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 261
    :cond_1
    iget-object v1, p0, Lcom/eta/carwake/SettingsActivity;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "queue_items"

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 262
    return-void
.end method

.method private shiftOthers(Landroid/view/View;IF)V
    .locals 4

    .line 417
    iget-object v0, p0, Lcom/eta/carwake/SettingsActivity;->rowViews:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 418
    iget-object v1, p0, Lcom/eta/carwake/SettingsActivity;->queue:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-eq v0, v1, :cond_0

    return-void

    .line 420
    :cond_0
    int-to-float v1, p2

    iget v2, p0, Lcom/eta/carwake/SettingsActivity;->dragRowH:I

    int-to-float v2, v2

    div-float/2addr p3, v2

    add-float/2addr v1, p3

    .line 421
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result p3

    .line 422
    const/4 v1, 0x0

    if-gez p3, :cond_1

    move p3, v1

    .line 423
    :cond_1
    add-int/lit8 v2, v0, -0x1

    if-le p3, v2, :cond_2

    move p3, v2

    .line 424
    :cond_2
    if-ne p3, p2, :cond_3

    iget-boolean v2, p0, Lcom/eta/carwake/SettingsActivity;->hasShifted:Z

    if-nez v2, :cond_3

    .line 426
    invoke-direct {p0}, Lcom/eta/carwake/SettingsActivity;->resetShift()V

    .line 427
    return-void

    .line 429
    :cond_3
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/eta/carwake/SettingsActivity;->hasShifted:Z

    .line 432
    nop

    :goto_0
    if-ge v1, v0, :cond_7

    .line 433
    iget-object v2, p0, Lcom/eta/carwake/SettingsActivity;->rowViews:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    .line 434
    if-ne v2, p1, :cond_4

    goto :goto_2

    .line 435
    :cond_4
    nop

    .line 436
    if-le p3, p2, :cond_5

    if-le v1, p2, :cond_5

    if-gt v1, p3, :cond_5

    iget v3, p0, Lcom/eta/carwake/SettingsActivity;->dragRowH:I

    neg-int v3, v3

    int-to-float v3, v3

    goto :goto_1

    .line 437
    :cond_5
    if-ge p3, p2, :cond_6

    if-lt v1, p3, :cond_6

    if-ge v1, p2, :cond_6

    iget v3, p0, Lcom/eta/carwake/SettingsActivity;->dragRowH:I

    int-to-float v3, v3

    goto :goto_1

    .line 438
    :cond_6
    const/4 v3, 0x0

    :goto_1
    invoke-direct {p0, v2, v3}, Lcom/eta/carwake/SettingsActivity;->animateTo(Landroid/view/View;F)V

    .line 432
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 440
    :cond_7
    return-void
.end method

.method private showAddMenu()V
    .locals 7

    .line 578
    const/4 v0, 0x6

    new-array v1, v0, [[Ljava/lang/String;

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/String;

    const-string v4, "music"

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-string v4, "\u97f3\u4e50\u8f6f\u4ef6"

    const/4 v6, 0x1

    aput-object v4, v3, v6

    aput-object v3, v1, v5

    new-array v3, v2, [Ljava/lang/String;

    const-string v4, "nav"

    aput-object v4, v3, v5

    const-string v4, "\u5bfc\u822a\u8f6f\u4ef6"

    aput-object v4, v3, v6

    aput-object v3, v1, v6

    new-array v3, v2, [Ljava/lang/String;

    const-string v4, "home"

    aput-object v4, v3, v5

    const-string v4, "\u8fd4\u56de\u4e3b\u9875"

    aput-object v4, v3, v6

    aput-object v3, v1, v2

    new-array v3, v2, [Ljava/lang/String;

    const-string v4, "play"

    aput-object v4, v3, v5

    const-string v4, "\u64ad\u653e\u97f3\u4e50"

    aput-object v4, v3, v6

    const/4 v4, 0x3

    aput-object v3, v1, v4

    new-array v3, v2, [Ljava/lang/String;

    const-string v4, "prev"

    aput-object v4, v3, v5

    const-string v4, "\u4e0a\u4e00\u9996"

    aput-object v4, v3, v6

    const/4 v4, 0x4

    aput-object v3, v1, v4

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "next"

    aput-object v3, v2, v5

    const-string v3, "\u4e0b\u4e00\u9996"

    aput-object v3, v2, v6

    const/4 v3, 0x5

    aput-object v2, v1, v3

    .line 582
    new-array v2, v0, [Ljava/lang/String;

    .line 583
    nop

    :goto_0
    if-ge v5, v0, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u6dfb\u52a0\uff1a"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget-object v4, v1, v5

    aget-object v4, v4, v6

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 584
    :cond_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 585
    const-string v3, "\u6dfb\u52a0\u542f\u52a8\u9879"

    invoke-virtual {v0, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v3, Lcom/eta/carwake/SettingsActivity$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0, v1}, Lcom/eta/carwake/SettingsActivity$$ExternalSyntheticLambda1;-><init>(Lcom/eta/carwake/SettingsActivity;[[Ljava/lang/String;)V

    .line 586
    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 587
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 588
    return-void
.end method

.method private toast(Ljava/lang/String;)V
    .locals 1

    .line 763
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 764
    return-void
.end method

.method private writeOnVals(Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 531
    iget-object v0, p0, Lcom/eta/carwake/SettingsActivity;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 532
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/16 v3, 0x40

    const-string v4, "item_on_"

    if-ge v2, v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 533
    :cond_0
    nop

    :goto_1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 534
    :cond_1
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 535
    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 715
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_0

    .line 716
    invoke-direct {p0, p1}, Lcom/eta/carwake/SettingsActivity;->hideInputIfTouchOutside(Landroid/view/MotionEvent;)V

    .line 718
    :cond_0
    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method synthetic lambda$addPlainSwitchRow$0$com-eta-carwake-SettingsActivity(Ljava/lang/String;Z)V
    .locals 1

    .line 638
    iget-object v0, p0, Lcom/eta/carwake/SettingsActivity;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 639
    const-string p1, "\u5df2\u4fdd\u5b58"

    invoke-direct {p0, p1}, Lcom/eta/carwake/SettingsActivity;->toast(Ljava/lang/String;)V

    .line 640
    return-void
.end method

.method synthetic lambda$makeHStepper$0$com-eta-carwake-SettingsActivity([IILandroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;)V
    .locals 1

    .line 690
    const/4 p6, 0x0

    aget v0, p1, p6

    if-le v0, p2, :cond_0

    .line 691
    aget p2, p1, p6

    add-int/lit8 p2, p2, -0x1

    aput p2, p1, p6

    .line 692
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    aget v0, p1, p6

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 693
    iget-object p2, p0, Lcom/eta/carwake/SettingsActivity;->sp:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    aget p1, p1, p6

    invoke-interface {p2, p5, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 694
    const-string p1, "\u5df2\u4fdd\u5b58"

    invoke-direct {p0, p1}, Lcom/eta/carwake/SettingsActivity;->toast(Ljava/lang/String;)V

    .line 696
    :cond_0
    return-void
.end method

.method synthetic lambda$makeHStepper$1$com-eta-carwake-SettingsActivity([IILandroid/widget/TextView;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;)V
    .locals 1

    .line 698
    const/4 p6, 0x0

    aget v0, p1, p6

    if-ge v0, p2, :cond_0

    .line 699
    aget p2, p1, p6

    add-int/lit8 p2, p2, 0x1

    aput p2, p1, p6

    .line 700
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    aget v0, p1, p6

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 701
    iget-object p2, p0, Lcom/eta/carwake/SettingsActivity;->sp:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    aget p1, p1, p6

    invoke-interface {p2, p5, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 702
    const-string p1, "\u5df2\u4fdd\u5b58"

    invoke-direct {p0, p1}, Lcom/eta/carwake/SettingsActivity;->toast(Ljava/lang/String;)V

    .line 704
    :cond_0
    return-void
.end method

.method synthetic lambda$onCreate$0$com-eta-carwake-SettingsActivity(Landroid/view/View;)V
    .locals 0

    .line 103
    iget-object p1, p0, Lcom/eta/carwake/SettingsActivity;->gapInputRef:Landroid/widget/EditText;

    invoke-direct {p0, p1}, Lcom/eta/carwake/SettingsActivity;->hideInput(Landroid/widget/EditText;)V

    return-void
.end method

.method synthetic lambda$onCreate$1$com-eta-carwake-SettingsActivity(Landroid/view/View;)V
    .locals 0

    .line 130
    invoke-direct {p0}, Lcom/eta/carwake/SettingsActivity;->showAddMenu()V

    return-void
.end method

.method synthetic lambda$onCreate$2$com-eta-carwake-SettingsActivity(Landroid/widget/EditText;Landroid/view/View;Z)V
    .locals 0

    .line 171
    if-nez p3, :cond_0

    invoke-direct {p0, p1}, Lcom/eta/carwake/SettingsActivity;->saveGapFrom(Landroid/widget/EditText;)V

    .line 172
    :cond_0
    return-void
.end method

.method synthetic lambda$onCreate$4$com-eta-carwake-SettingsActivity(Landroid/widget/EditText;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 1

    .line 177
    const/4 p2, 0x6

    const/4 v0, 0x0

    if-eq p3, p2, :cond_1

    const/4 p2, 0x5

    if-eq p3, p2, :cond_1

    if-eqz p4, :cond_0

    .line 179
    invoke-virtual {p4}, Landroid/view/KeyEvent;->getAction()I

    move-result p2

    if-nez p2, :cond_0

    .line 180
    invoke-virtual {p4}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p2

    const/16 p3, 0x42

    if-ne p2, p3, :cond_0

    goto :goto_0

    .line 188
    :cond_0
    return v0

    .line 181
    :cond_1
    :goto_0
    invoke-virtual {p1}, Landroid/widget/EditText;->clearFocus()V

    .line 182
    nop

    .line 184
    const-string p2, "input_method"

    invoke-virtual {p0, p2}, Lcom/eta/carwake/SettingsActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/inputmethod/InputMethodManager;

    .line 185
    if-eqz p2, :cond_2

    invoke-virtual {p1}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object p1

    invoke-virtual {p2, p1, v0}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 186
    :cond_2
    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$rebuildQueueCard$0$com-eta-carwake-SettingsActivity(Ljava/lang/String;Z)V
    .locals 1

    .line 309
    iget-object v0, p0, Lcom/eta/carwake/SettingsActivity;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 310
    const-string p1, "\u5df2\u4fdd\u5b58"

    invoke-direct {p0, p1}, Lcom/eta/carwake/SettingsActivity;->toast(Ljava/lang/String;)V

    .line 311
    return-void
.end method

.method synthetic lambda$rebuildQueueCard$1$com-eta-carwake-SettingsActivity(ILandroid/view/View;)V
    .locals 0

    .line 324
    invoke-direct {p0, p1}, Lcom/eta/carwake/SettingsActivity;->removeQueueItem(I)V

    .line 325
    const-string p1, "\u5df2\u5220\u9664"

    invoke-direct {p0, p1}, Lcom/eta/carwake/SettingsActivity;->toast(Ljava/lang/String;)V

    .line 326
    return-void
.end method

.method synthetic lambda$showAddMenu$0$com-eta-carwake-SettingsActivity([[Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 586
    aget-object p1, p1, p3

    const/4 p2, 0x0

    aget-object p1, p1, p2

    invoke-direct {p0, p1}, Lcom/eta/carwake/SettingsActivity;->addItem(Ljava/lang/String;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 16

    .line 77
    move-object/from16 v1, p0

    invoke-super/range {p0 .. p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 80
    const/4 v2, 0x1

    :try_start_0
    invoke-virtual/range {p0 .. p0}, Lcom/eta/carwake/SettingsActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 81
    invoke-virtual {v0, v2}, Landroid/view/Window;->requestFeature(I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 83
    goto :goto_0

    .line 82
    :catchall_0
    move-exception v0

    .line 84
    :goto_0
    const-string v0, "carwake_config"

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v3}, Lcom/eta/carwake/SettingsActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, v1, Lcom/eta/carwake/SettingsActivity;->sp:Landroid/content/SharedPreferences;

    .line 86
    new-instance v4, Landroid/widget/ScrollView;

    invoke-direct {v4, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 87
    const v0, -0x80807

    invoke-virtual {v4, v0}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 88
    invoke-virtual {v4, v2}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 90
    :try_start_1
    invoke-virtual/range {p0 .. p0}, Lcom/eta/carwake/SettingsActivity;->getWindow()Landroid/view/Window;

    move-result-object v5

    .line 91
    invoke-virtual {v5, v0}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 92
    invoke-virtual {v5, v0}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 93
    invoke-virtual {v5}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 94
    invoke-virtual {v5}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v5

    or-int/lit16 v5, v5, 0x2000

    .line 93
    invoke-virtual {v0, v5}, Landroid/view/View;->setSystemUiVisibility(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 97
    goto :goto_1

    .line 96
    :catchall_1
    move-exception v0

    .line 99
    :goto_1
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 100
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 101
    const/16 v5, 0x10

    invoke-direct {v1, v5}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v6

    const/16 v7, 0x12

    invoke-direct {v1, v7}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v8

    invoke-direct {v1, v5}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v9

    const/16 v10, 0x1c

    invoke-direct {v1, v10}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v10

    invoke-virtual {v0, v6, v8, v9, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 103
    new-instance v6, Lcom/eta/carwake/SettingsActivity$$ExternalSyntheticLambda6;

    invoke-direct {v6, v1}, Lcom/eta/carwake/SettingsActivity$$ExternalSyntheticLambda6;-><init>(Lcom/eta/carwake/SettingsActivity;)V

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 104
    new-instance v6, Landroid/view/ViewGroup$LayoutParams;

    const/4 v8, -0x1

    const/4 v9, -0x2

    invoke-direct {v6, v8, v9}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v0, v6}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 108
    const-string v6, "\u8bed\u97f3"

    invoke-direct {v1, v0, v6}, Lcom/eta/carwake/SettingsActivity;->addSectionLabel(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 109
    invoke-direct {v1, v0}, Lcom/eta/carwake/SettingsActivity;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 110
    const-string v8, "\u8f66\u673a\u7aef\u5c0f\u7231"

    const-string v10, "voice_wake_car_xiaoai"

    invoke-direct {v1, v6, v8, v10, v2}, Lcom/eta/carwake/SettingsActivity;->addPlainSwitchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 113
    const-string v6, "\u6295\u5c4f\u8fde\u63a5\u6210\u529f\u540e\u542f\u52a8\u9879"

    invoke-direct {v1, v0, v6}, Lcom/eta/carwake/SettingsActivity;->addSectionLabel(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 114
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 115
    const-string v8, "\u4ece\u4e0a\u5230\u4e0b\u4f9d\u6b21\u6267\u884c\uff0c\u6309\u4f4f \u2261 \u62d6\u52a8\u8c03\u6574\u987a\u5e8f"

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 116
    const/high16 v8, 0x41500000    # 13.0f

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 117
    const v8, -0x75756d

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 118
    const/4 v10, 0x4

    invoke-direct {v1, v10}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v11

    const/4 v12, 0x6

    invoke-direct {v1, v12}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v13

    invoke-direct {v1, v10}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v14

    const/16 v15, 0x8

    invoke-direct {v1, v15}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v12

    invoke-virtual {v6, v11, v13, v14, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 119
    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 121
    invoke-direct {v1, v0}, Lcom/eta/carwake/SettingsActivity;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v6

    iput-object v6, v1, Lcom/eta/carwake/SettingsActivity;->cardQueue:Landroid/widget/LinearLayout;

    .line 122
    invoke-direct/range {p0 .. p0}, Lcom/eta/carwake/SettingsActivity;->rebuildQueueCard()V

    .line 124
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 125
    const-string v11, "\uff0b \u6dfb\u52a0\u542f\u52a8\u9879"

    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 126
    const/high16 v11, 0x41700000    # 15.0f

    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 127
    const v12, -0xcb7b01

    invoke-virtual {v6, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 128
    const/16 v12, 0x11

    invoke-virtual {v6, v12}, Landroid/widget/TextView;->setGravity(I)V

    .line 129
    invoke-direct {v1, v15}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v13

    const/16 v14, 0xe

    invoke-direct {v1, v14}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v14

    invoke-direct {v1, v15}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v8

    invoke-direct {v1, v10}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v15

    invoke-virtual {v6, v13, v14, v8, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 130
    new-instance v8, Lcom/eta/carwake/SettingsActivity$$ExternalSyntheticLambda7;

    invoke-direct {v8, v1}, Lcom/eta/carwake/SettingsActivity$$ExternalSyntheticLambda7;-><init>(Lcom/eta/carwake/SettingsActivity;)V

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 131
    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 134
    const-string v6, "\u6267\u884c\u95f4\u9694"

    invoke-direct {v1, v0, v6}, Lcom/eta/carwake/SettingsActivity;->addSectionLabel(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 135
    invoke-direct {v1, v0}, Lcom/eta/carwake/SettingsActivity;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 136
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 137
    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 138
    invoke-virtual {v8, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 139
    invoke-direct {v1, v7}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v5

    const/16 v7, 0xc

    invoke-direct {v1, v7}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v13

    invoke-direct {v1, v7}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v14

    invoke-direct {v1, v7}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v7

    invoke-virtual {v8, v5, v13, v14, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 140
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 141
    const-string v7, "\u9879\u95f4\u95f4\u9694"

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 142
    const/high16 v7, 0x41880000    # 17.0f

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 143
    const v7, -0xe5e5e2

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 144
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v13, v3, v9, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v5, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 148
    new-instance v5, Landroid/widget/EditText;

    invoke-direct {v5, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 149
    const/4 v13, 0x2

    invoke-virtual {v5, v13}, Landroid/widget/EditText;->setInputType(I)V

    .line 150
    iget-object v13, v1, Lcom/eta/carwake/SettingsActivity;->sp:Landroid/content/SharedPreferences;

    const-string v14, "item_gap_sec"

    invoke-interface {v13, v14, v10}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v13

    .line 151
    if-lt v13, v2, :cond_1

    const/16 v14, 0x3c

    if-le v13, v14, :cond_0

    goto :goto_2

    :cond_0
    move v10, v13

    .line 152
    :cond_1
    :goto_2
    invoke-static {v10}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v5, v10}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 153
    invoke-virtual {v5, v11}, Landroid/widget/EditText;->setTextSize(F)V

    .line 154
    invoke-virtual {v5, v7}, Landroid/widget/EditText;->setTextColor(I)V

    .line 155
    const/16 v7, 0x38

    invoke-direct {v1, v7}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/widget/EditText;->setMinWidth(I)V

    .line 156
    invoke-virtual {v5, v12}, Landroid/widget/EditText;->setGravity(I)V

    .line 157
    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v7}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 158
    const v10, -0xd0d0b

    invoke-virtual {v7, v10}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 159
    const/16 v10, 0xa

    invoke-direct {v1, v10}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v11

    int-to-float v11, v11

    invoke-virtual {v7, v11}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 160
    invoke-virtual {v5, v7}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 161
    invoke-direct {v1, v10}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v7

    const/4 v11, 0x7

    invoke-direct {v1, v11}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v13

    invoke-direct {v1, v10}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v10

    invoke-direct {v1, v11}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v11

    invoke-virtual {v5, v7, v13, v10, v11}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 162
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 164
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 165
    const-string v9, "\u79d2"

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 166
    const/high16 v9, 0x41600000    # 14.0f

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 167
    const v9, -0x75756d

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 168
    const/4 v9, 0x6

    invoke-direct {v1, v9}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v9

    invoke-virtual {v7, v9, v3, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 169
    invoke-virtual {v8, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 170
    new-instance v7, Lcom/eta/carwake/SettingsActivity$$ExternalSyntheticLambda8;

    invoke-direct {v7, v1, v5}, Lcom/eta/carwake/SettingsActivity$$ExternalSyntheticLambda8;-><init>(Lcom/eta/carwake/SettingsActivity;Landroid/widget/EditText;)V

    invoke-virtual {v5, v7}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 173
    new-instance v7, Lcom/eta/carwake/SettingsActivity$$ExternalSyntheticLambda9;

    invoke-direct {v7, v5}, Lcom/eta/carwake/SettingsActivity$$ExternalSyntheticLambda9;-><init>(Landroid/widget/EditText;)V

    invoke-virtual {v5, v7}, Landroid/widget/EditText;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 174
    iput-object v5, v1, Lcom/eta/carwake/SettingsActivity;->gapInputRef:Landroid/widget/EditText;

    .line 176
    new-instance v7, Lcom/eta/carwake/SettingsActivity$$ExternalSyntheticLambda10;

    invoke-direct {v7, v1, v5}, Lcom/eta/carwake/SettingsActivity$$ExternalSyntheticLambda10;-><init>(Lcom/eta/carwake/SettingsActivity;Landroid/widget/EditText;)V

    invoke-virtual {v5, v7}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 191
    invoke-virtual {v5, v2}, Landroid/widget/EditText;->setMaxLines(I)V

    .line 192
    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 195
    const-string v5, "\u6295\u5c4f\u65ad\u5f00\u65f6"

    invoke-direct {v1, v0, v5}, Lcom/eta/carwake/SettingsActivity;->addSectionLabel(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 196
    invoke-direct {v1, v0}, Lcom/eta/carwake/SettingsActivity;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 197
    const-string v6, "\u81ea\u52a8\u6682\u505c\u97f3\u4e50"

    const-string v7, "pause_music_on_disconnect"

    invoke-direct {v1, v5, v6, v7, v2}, Lcom/eta/carwake/SettingsActivity;->addPlainSwitchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 198
    const-string v2, "\u7ed3\u675f\u540e\u53f0\u97f3\u4e50\u8f6f\u4ef6"

    const-string v6, "kill_music_app_on_disconnect"

    invoke-direct {v1, v5, v2, v6, v3}, Lcom/eta/carwake/SettingsActivity;->addPlainSwitchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 201
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 202
    const-string v5, "\u9700\u5728 LSPosed \u542f\u7528\u6a21\u5757\u5e76\u52fe\u9009 CarWith\uff08com.miui.carlink\uff09\u4f5c\u7528\u57df\n\u6539\u52a8\u5728\u4e0b\u6b21\u6295\u5c4f\u8fde\u63a5/\u65ad\u5f00\u4e8b\u4ef6\u65f6\u751f\u6548"

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 204
    const/high16 v5, 0x41400000    # 12.0f

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 205
    const v5, -0x75756d

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 206
    invoke-virtual {v2, v12}, Landroid/widget/TextView;->setGravity(I)V

    .line 207
    const/16 v5, 0x8

    invoke-direct {v1, v5}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v6

    const/16 v7, 0x14

    invoke-direct {v1, v7}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v7

    invoke-direct {v1, v5}, Lcom/eta/carwake/SettingsActivity;->dp(I)I

    move-result v5

    invoke-virtual {v2, v6, v7, v5, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 208
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 210
    invoke-virtual {v1, v4}, Lcom/eta/carwake/SettingsActivity;->setContentView(Landroid/view/View;)V

    .line 211
    return-void
.end method

.method protected onPause()V
    .locals 1

    .line 216
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 217
    iget-object v0, p0, Lcom/eta/carwake/SettingsActivity;->gapInputRef:Landroid/widget/EditText;

    if-eqz v0, :cond_0

    .line 218
    iget-object v0, p0, Lcom/eta/carwake/SettingsActivity;->gapInputRef:Landroid/widget/EditText;

    invoke-direct {p0, v0}, Lcom/eta/carwake/SettingsActivity;->hideInput(Landroid/widget/EditText;)V

    .line 219
    iget-object v0, p0, Lcom/eta/carwake/SettingsActivity;->gapInputRef:Landroid/widget/EditText;

    invoke-direct {p0, v0}, Lcom/eta/carwake/SettingsActivity;->saveGapFrom(Landroid/widget/EditText;)V

    .line 221
    :cond_0
    return-void
.end method
