.class Lcom/eta/carwake/SettingsActivity$HyperSwitch;
.super Landroid/view/View;
.source "SettingsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/eta/carwake/SettingsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "HyperSwitch"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/eta/carwake/SettingsActivity$HyperSwitch$OnChangedListener;
    }
.end annotation


# instance fields
.field private anim:Landroid/animation/ValueAnimator;

.field private checked:Z

.field private listener:Lcom/eta/carwake/SettingsActivity$HyperSwitch$OnChangedListener;

.field private thumbPos:F


# direct methods
.method public constructor <init>(Landroid/content/Context;Z)V
    .locals 0

    .line 788
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 789
    iput-boolean p2, p0, Lcom/eta/carwake/SettingsActivity$HyperSwitch;->checked:Z

    .line 790
    if-eqz p2, :cond_0

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput p1, p0, Lcom/eta/carwake/SettingsActivity$HyperSwitch;->thumbPos:F

    .line 791
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/eta/carwake/SettingsActivity$HyperSwitch;->setClickable(Z)V

    .line 792
    new-instance p1, Lcom/eta/carwake/SettingsActivity$HyperSwitch$1;

    invoke-direct {p1, p0}, Lcom/eta/carwake/SettingsActivity$HyperSwitch$1;-><init>(Lcom/eta/carwake/SettingsActivity$HyperSwitch;)V

    invoke-virtual {p0, p1}, Lcom/eta/carwake/SettingsActivity$HyperSwitch;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 798
    return-void
.end method

.method static synthetic access$1102(Lcom/eta/carwake/SettingsActivity$HyperSwitch;F)F
    .locals 0

    .line 782
    iput p1, p0, Lcom/eta/carwake/SettingsActivity$HyperSwitch;->thumbPos:F

    return p1
.end method

.method private blend(IIF)I
    .locals 4

    .line 878
    nop

    .line 879
    shr-int/lit8 v0, p1, 0x10

    and-int/lit16 v0, v0, 0xff

    int-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v1, p3

    mul-float/2addr v0, v1

    shr-int/lit8 v2, p2, 0x10

    and-int/lit16 v2, v2, 0xff

    int-to-float v2, v2

    mul-float/2addr v2, p3

    add-float/2addr v0, v2

    float-to-int v0, v0

    .line 880
    shr-int/lit8 v2, p1, 0x8

    and-int/lit16 v2, v2, 0xff

    int-to-float v2, v2

    mul-float/2addr v2, v1

    shr-int/lit8 v3, p2, 0x8

    and-int/lit16 v3, v3, 0xff

    int-to-float v3, v3

    mul-float/2addr v3, p3

    add-float/2addr v2, v3

    float-to-int v2, v2

    .line 881
    and-int/lit16 p1, p1, 0xff

    int-to-float p1, p1

    mul-float/2addr p1, v1

    and-int/lit16 p2, p2, 0xff

    int-to-float p2, p2

    mul-float/2addr p2, p3

    add-float/2addr p1, p2

    float-to-int p1, p1

    .line 882
    const/high16 p2, -0x1000000

    shl-int/lit8 p3, v0, 0x10

    or-int/2addr p2, p3

    shl-int/lit8 p3, v2, 0x8

    or-int/2addr p2, p3

    or-int/2addr p1, p2

    return p1
.end method

.method private dp2(F)I
    .locals 1

    .line 849
    invoke-virtual {p0}, Lcom/eta/carwake/SettingsActivity$HyperSwitch;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method


# virtual methods
.method public isChecked()Z
    .locals 1

    .line 801
    iget-boolean v0, p0, Lcom/eta/carwake/SettingsActivity$HyperSwitch;->checked:Z

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 11

    .line 854
    invoke-virtual {p0}, Lcom/eta/carwake/SettingsActivity$HyperSwitch;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/eta/carwake/SettingsActivity$HyperSwitch;->getHeight()I

    move-result v1

    .line 855
    int-to-float v1, v1

    const v2, 0x3f59999a    # 0.85f

    mul-float/2addr v2, v1

    .line 856
    const/high16 v3, 0x40000000    # 2.0f

    div-float v4, v2, v3

    .line 857
    sub-float v5, v1, v2

    div-float/2addr v5, v3

    .line 859
    new-instance v6, Landroid/graphics/Paint;

    const/4 v7, 0x1

    invoke-direct {v6, v7}, Landroid/graphics/Paint;-><init>(I)V

    .line 861
    nop

    .line 862
    iget-boolean v8, p0, Lcom/eta/carwake/SettingsActivity$HyperSwitch;->checked:Z

    const v9, -0x1d1d18

    if-eqz v8, :cond_0

    iget v8, p0, Lcom/eta/carwake/SettingsActivity$HyperSwitch;->thumbPos:F

    const v10, -0xcb7b01

    invoke-direct {p0, v9, v10, v8}, Lcom/eta/carwake/SettingsActivity$HyperSwitch;->blend(IIF)I

    move-result v9

    :cond_0
    invoke-virtual {v6, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 863
    new-instance v8, Landroid/graphics/RectF;

    int-to-float v0, v0

    add-float/2addr v2, v5

    const/4 v9, 0x0

    invoke-direct {v8, v9, v5, v0, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 864
    invoke-virtual {p1, v8, v4, v4, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 866
    const/high16 v2, 0x40200000    # 2.5f

    invoke-direct {p0, v2}, Lcom/eta/carwake/SettingsActivity$HyperSwitch;->dp2(F)I

    move-result v2

    int-to-float v2, v2

    .line 867
    sub-float/2addr v4, v2

    .line 868
    add-float v5, v2, v4

    mul-float/2addr v2, v3

    sub-float/2addr v0, v2

    mul-float v2, v4, v3

    sub-float/2addr v0, v2

    iget v2, p0, Lcom/eta/carwake/SettingsActivity$HyperSwitch;->thumbPos:F

    mul-float/2addr v0, v2

    add-float/2addr v5, v0

    .line 869
    div-float/2addr v1, v3

    .line 870
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v7}, Landroid/graphics/Paint;-><init>(I)V

    .line 872
    const/4 v2, -0x1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 873
    const/high16 v2, 0x3fc00000    # 1.5f

    invoke-direct {p0, v2}, Lcom/eta/carwake/SettingsActivity$HyperSwitch;->dp2(F)I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x3f000000    # 0.5f

    invoke-direct {p0, v3}, Lcom/eta/carwake/SettingsActivity$HyperSwitch;->dp2(F)I

    move-result v3

    int-to-float v3, v3

    const/high16 v6, 0x22000000

    invoke-virtual {v0, v2, v9, v3, v6}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 874
    invoke-virtual {p1, v5, v1, v4, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 875
    return-void
.end method

.method protected onMeasure(II)V
    .locals 0

    .line 844
    const/high16 p1, 0x42500000    # 52.0f

    invoke-direct {p0, p1}, Lcom/eta/carwake/SettingsActivity$HyperSwitch;->dp2(F)I

    move-result p1

    const/high16 p2, 0x42000000    # 32.0f

    invoke-direct {p0, p2}, Lcom/eta/carwake/SettingsActivity$HyperSwitch;->dp2(F)I

    move-result p2

    .line 845
    invoke-virtual {p0, p1, p2}, Lcom/eta/carwake/SettingsActivity$HyperSwitch;->setMeasuredDimension(II)V

    .line 846
    return-void
.end method

.method public setCheckedAnimated(Z)V
    .locals 3

    .line 815
    iput-boolean p1, p0, Lcom/eta/carwake/SettingsActivity$HyperSwitch;->checked:Z

    .line 816
    iget-object v0, p0, Lcom/eta/carwake/SettingsActivity$HyperSwitch;->anim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/eta/carwake/SettingsActivity$HyperSwitch;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 817
    :cond_0
    iget v0, p0, Lcom/eta/carwake/SettingsActivity$HyperSwitch;->thumbPos:F

    if-eqz p1, :cond_1

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 818
    :goto_0
    const/4 v1, 0x2

    new-array v1, v1, [F

    const/4 v2, 0x0

    aput v0, v1, v2

    const/4 v0, 0x1

    aput p1, v1, v0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/eta/carwake/SettingsActivity$HyperSwitch;->anim:Landroid/animation/ValueAnimator;

    .line 819
    iget-object p1, p0, Lcom/eta/carwake/SettingsActivity$HyperSwitch;->anim:Landroid/animation/ValueAnimator;

    const-wide/16 v0, 0xc8

    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 820
    iget-object p1, p0, Lcom/eta/carwake/SettingsActivity$HyperSwitch;->anim:Landroid/animation/ValueAnimator;

    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 821
    iget-object p1, p0, Lcom/eta/carwake/SettingsActivity$HyperSwitch;->anim:Landroid/animation/ValueAnimator;

    new-instance v0, Lcom/eta/carwake/SettingsActivity$HyperSwitch$2;

    invoke-direct {v0, p0}, Lcom/eta/carwake/SettingsActivity$HyperSwitch$2;-><init>(Lcom/eta/carwake/SettingsActivity$HyperSwitch;)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 828
    iget-object p1, p0, Lcom/eta/carwake/SettingsActivity$HyperSwitch;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 829
    iget-object p1, p0, Lcom/eta/carwake/SettingsActivity$HyperSwitch;->listener:Lcom/eta/carwake/SettingsActivity$HyperSwitch$OnChangedListener;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/eta/carwake/SettingsActivity$HyperSwitch;->listener:Lcom/eta/carwake/SettingsActivity$HyperSwitch$OnChangedListener;

    iget-boolean v0, p0, Lcom/eta/carwake/SettingsActivity$HyperSwitch;->checked:Z

    invoke-interface {p1, v0}, Lcom/eta/carwake/SettingsActivity$HyperSwitch$OnChangedListener;->onChanged(Z)V

    .line 830
    :cond_2
    return-void
.end method

.method public setCheckedSilently(Z)V
    .locals 0

    .line 805
    iput-boolean p1, p0, Lcom/eta/carwake/SettingsActivity$HyperSwitch;->checked:Z

    .line 806
    if-eqz p1, :cond_0

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput p1, p0, Lcom/eta/carwake/SettingsActivity$HyperSwitch;->thumbPos:F

    .line 807
    invoke-virtual {p0}, Lcom/eta/carwake/SettingsActivity$HyperSwitch;->invalidate()V

    .line 808
    return-void
.end method

.method public setOnChangedListener(Lcom/eta/carwake/SettingsActivity$HyperSwitch$OnChangedListener;)V
    .locals 0

    .line 839
    iput-object p1, p0, Lcom/eta/carwake/SettingsActivity$HyperSwitch;->listener:Lcom/eta/carwake/SettingsActivity$HyperSwitch$OnChangedListener;

    .line 840
    return-void
.end method

.method public toggle()V
    .locals 1

    .line 811
    iget-boolean v0, p0, Lcom/eta/carwake/SettingsActivity$HyperSwitch;->checked:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Lcom/eta/carwake/SettingsActivity$HyperSwitch;->setCheckedAnimated(Z)V

    .line 812
    return-void
.end method
