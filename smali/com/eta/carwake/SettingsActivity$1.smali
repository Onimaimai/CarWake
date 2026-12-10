.class Lcom/eta/carwake/SettingsActivity$1;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eta/carwake/SettingsActivity;->attachDrag(Landroid/view/View;Landroid/view/View;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/eta/carwake/SettingsActivity;

.field final synthetic val$pos:I

.field final synthetic val$row:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/eta/carwake/SettingsActivity;Landroid/view/View;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 350
    iput-object p2, p0, Lcom/eta/carwake/SettingsActivity$1;->val$row:Landroid/view/View;

    iput p3, p0, Lcom/eta/carwake/SettingsActivity$1;->val$pos:I

    iput-object p1, p0, Lcom/eta/carwake/SettingsActivity$1;->this$0:Lcom/eta/carwake/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 11

    .line 353
    iget-object p1, p0, Lcom/eta/carwake/SettingsActivity$1;->val$row:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    .line 354
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    const/4 v3, 0x1

    packed-switch v0, :pswitch_data_0

    .line 408
    return v2

    .line 394
    :pswitch_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iget-object p2, p0, Lcom/eta/carwake/SettingsActivity$1;->this$0:Lcom/eta/carwake/SettingsActivity;

    invoke-static {p2}, Lcom/eta/carwake/SettingsActivity;->access$100(Lcom/eta/carwake/SettingsActivity;)F

    move-result p2

    sub-float/2addr p1, p2

    .line 395
    iget-object p2, p0, Lcom/eta/carwake/SettingsActivity$1;->this$0:Lcom/eta/carwake/SettingsActivity;

    invoke-static {p2, p1}, Lcom/eta/carwake/SettingsActivity;->access$302(Lcom/eta/carwake/SettingsActivity;F)F

    .line 396
    iget-object p2, p0, Lcom/eta/carwake/SettingsActivity$1;->val$row:Landroid/view/View;

    iget-object v0, p0, Lcom/eta/carwake/SettingsActivity$1;->this$0:Lcom/eta/carwake/SettingsActivity;

    invoke-static {v0}, Lcom/eta/carwake/SettingsActivity;->access$200(Lcom/eta/carwake/SettingsActivity;)F

    move-result v0

    add-float/2addr v0, p1

    invoke-virtual {p2, v0}, Landroid/view/View;->setTranslationY(F)V

    .line 397
    iget-object p2, p0, Lcom/eta/carwake/SettingsActivity$1;->this$0:Lcom/eta/carwake/SettingsActivity;

    iget-object v0, p0, Lcom/eta/carwake/SettingsActivity$1;->val$row:Landroid/view/View;

    iget v1, p0, Lcom/eta/carwake/SettingsActivity$1;->val$pos:I

    iget-object v2, p0, Lcom/eta/carwake/SettingsActivity$1;->this$0:Lcom/eta/carwake/SettingsActivity;

    invoke-static {v2}, Lcom/eta/carwake/SettingsActivity;->access$200(Lcom/eta/carwake/SettingsActivity;)F

    move-result v2

    add-float/2addr v2, p1

    invoke-static {p2, v0, v1, v2}, Lcom/eta/carwake/SettingsActivity;->access$700(Lcom/eta/carwake/SettingsActivity;Landroid/view/View;IF)V

    .line 398
    return v3

    .line 401
    :pswitch_1
    if-eqz p1, :cond_0

    .line 402
    invoke-interface {p1, v2}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 404
    :cond_0
    iget-object p1, p0, Lcom/eta/carwake/SettingsActivity$1;->val$row:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->setAlpha(F)V

    .line 405
    iget-object p1, p0, Lcom/eta/carwake/SettingsActivity$1;->this$0:Lcom/eta/carwake/SettingsActivity;

    iget-object p2, p0, Lcom/eta/carwake/SettingsActivity$1;->val$row:Landroid/view/View;

    iget v0, p0, Lcom/eta/carwake/SettingsActivity$1;->val$pos:I

    iget-object v1, p0, Lcom/eta/carwake/SettingsActivity$1;->this$0:Lcom/eta/carwake/SettingsActivity;

    invoke-static {v1}, Lcom/eta/carwake/SettingsActivity;->access$200(Lcom/eta/carwake/SettingsActivity;)F

    move-result v1

    iget-object v2, p0, Lcom/eta/carwake/SettingsActivity$1;->this$0:Lcom/eta/carwake/SettingsActivity;

    invoke-static {v2}, Lcom/eta/carwake/SettingsActivity;->access$300(Lcom/eta/carwake/SettingsActivity;)F

    move-result v2

    add-float/2addr v1, v2

    invoke-static {p1, p2, v0, v1}, Lcom/eta/carwake/SettingsActivity;->access$800(Lcom/eta/carwake/SettingsActivity;Landroid/view/View;IF)V

    .line 406
    return v3

    .line 356
    :pswitch_2
    if-eqz p1, :cond_1

    .line 357
    invoke-interface {p1, v3}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 359
    :cond_1
    iget-object p1, p0, Lcom/eta/carwake/SettingsActivity$1;->this$0:Lcom/eta/carwake/SettingsActivity;

    iget-object v0, p0, Lcom/eta/carwake/SettingsActivity$1;->val$row:Landroid/view/View;

    invoke-static {p1, v0}, Lcom/eta/carwake/SettingsActivity;->access$002(Lcom/eta/carwake/SettingsActivity;Landroid/view/View;)Landroid/view/View;

    .line 360
    iget-object p1, p0, Lcom/eta/carwake/SettingsActivity$1;->this$0:Lcom/eta/carwake/SettingsActivity;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    invoke-static {p1, p2}, Lcom/eta/carwake/SettingsActivity;->access$102(Lcom/eta/carwake/SettingsActivity;F)F

    .line 361
    iget-object p1, p0, Lcom/eta/carwake/SettingsActivity$1;->this$0:Lcom/eta/carwake/SettingsActivity;

    iget-object p2, p0, Lcom/eta/carwake/SettingsActivity$1;->val$row:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getTranslationY()F

    move-result p2

    invoke-static {p1, p2}, Lcom/eta/carwake/SettingsActivity;->access$202(Lcom/eta/carwake/SettingsActivity;F)F

    .line 362
    iget-object p1, p0, Lcom/eta/carwake/SettingsActivity$1;->this$0:Lcom/eta/carwake/SettingsActivity;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/eta/carwake/SettingsActivity;->access$302(Lcom/eta/carwake/SettingsActivity;F)F

    .line 364
    iget-object p1, p0, Lcom/eta/carwake/SettingsActivity$1;->this$0:Lcom/eta/carwake/SettingsActivity;

    invoke-static {p1}, Lcom/eta/carwake/SettingsActivity;->access$400(Lcom/eta/carwake/SettingsActivity;)Ljava/util/List;

    move-result-object p1

    iget-object p2, p0, Lcom/eta/carwake/SettingsActivity$1;->val$row:Landroid/view/View;

    invoke-interface {p1, p2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    .line 365
    if-ltz p1, :cond_2

    add-int/lit8 p2, p1, 0x1

    iget-object v0, p0, Lcom/eta/carwake/SettingsActivity$1;->this$0:Lcom/eta/carwake/SettingsActivity;

    invoke-static {v0}, Lcom/eta/carwake/SettingsActivity;->access$400(Lcom/eta/carwake/SettingsActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p2, v0, :cond_2

    .line 366
    iget-object p1, p0, Lcom/eta/carwake/SettingsActivity$1;->this$0:Lcom/eta/carwake/SettingsActivity;

    invoke-static {p1}, Lcom/eta/carwake/SettingsActivity;->access$400(Lcom/eta/carwake/SettingsActivity;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    .line 367
    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result p1

    iget-object p2, p0, Lcom/eta/carwake/SettingsActivity$1;->val$row:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getTop()I

    move-result p2

    sub-int/2addr p1, p2

    .line 368
    iget-object p2, p0, Lcom/eta/carwake/SettingsActivity$1;->this$0:Lcom/eta/carwake/SettingsActivity;

    invoke-static {v3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {p2, p1}, Lcom/eta/carwake/SettingsActivity;->access$502(Lcom/eta/carwake/SettingsActivity;I)I

    .line 369
    goto :goto_0

    :cond_2
    if-lez p1, :cond_3

    .line 370
    iget-object p2, p0, Lcom/eta/carwake/SettingsActivity$1;->this$0:Lcom/eta/carwake/SettingsActivity;

    invoke-static {p2}, Lcom/eta/carwake/SettingsActivity;->access$400(Lcom/eta/carwake/SettingsActivity;)Ljava/util/List;

    move-result-object p2

    sub-int/2addr p1, v3

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    .line 371
    iget-object p2, p0, Lcom/eta/carwake/SettingsActivity$1;->val$row:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getTop()I

    move-result p2

    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result p1

    sub-int/2addr p2, p1

    .line 372
    iget-object p1, p0, Lcom/eta/carwake/SettingsActivity$1;->this$0:Lcom/eta/carwake/SettingsActivity;

    invoke-static {v3, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-static {p1, p2}, Lcom/eta/carwake/SettingsActivity;->access$502(Lcom/eta/carwake/SettingsActivity;I)I

    .line 373
    goto :goto_0

    .line 374
    :cond_3
    iget-object p1, p0, Lcom/eta/carwake/SettingsActivity$1;->this$0:Lcom/eta/carwake/SettingsActivity;

    iget-object p2, p0, Lcom/eta/carwake/SettingsActivity$1;->val$row:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result p2

    invoke-static {v3, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-static {p1, p2}, Lcom/eta/carwake/SettingsActivity;->access$502(Lcom/eta/carwake/SettingsActivity;I)I

    .line 379
    :goto_0
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 380
    const/high16 p2, 0x33000000

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 381
    iget-object p2, p0, Lcom/eta/carwake/SettingsActivity$1;->this$0:Lcom/eta/carwake/SettingsActivity;

    const/16 v0, 0xc

    invoke-static {p2, v0}, Lcom/eta/carwake/SettingsActivity;->access$600(Lcom/eta/carwake/SettingsActivity;I)I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 382
    new-instance p2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 383
    const/4 v4, -0x1

    invoke-virtual {p2, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 384
    iget-object v4, p0, Lcom/eta/carwake/SettingsActivity$1;->this$0:Lcom/eta/carwake/SettingsActivity;

    invoke-static {v4, v0}, Lcom/eta/carwake/SettingsActivity;->access$600(Lcom/eta/carwake/SettingsActivity;I)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p2, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 385
    iget-object v0, p0, Lcom/eta/carwake/SettingsActivity$1;->this$0:Lcom/eta/carwake/SettingsActivity;

    invoke-static {v0, v3}, Lcom/eta/carwake/SettingsActivity;->access$600(Lcom/eta/carwake/SettingsActivity;I)I

    move-result v0

    const v4, -0x633801

    invoke-virtual {p2, v0, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 386
    new-instance v0, Landroid/graphics/drawable/LayerDrawable;

    const/4 v4, 0x2

    new-array v4, v4, [Landroid/graphics/drawable/Drawable;

    aput-object p1, v4, v2

    aput-object p2, v4, v3

    invoke-direct {v0, v4}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    .line 389
    iget-object p1, p0, Lcom/eta/carwake/SettingsActivity$1;->this$0:Lcom/eta/carwake/SettingsActivity;

    const/4 p2, 0x3

    invoke-static {p1, p2}, Lcom/eta/carwake/SettingsActivity;->access$600(Lcom/eta/carwake/SettingsActivity;I)I

    move-result v10

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v5, v0

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/drawable/LayerDrawable;->setLayerInset(IIIII)V

    .line 390
    iget-object p1, p0, Lcom/eta/carwake/SettingsActivity$1;->val$row:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 391
    iget-object p1, p0, Lcom/eta/carwake/SettingsActivity$1;->val$row:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->setAlpha(F)V

    .line 392
    return v3

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
