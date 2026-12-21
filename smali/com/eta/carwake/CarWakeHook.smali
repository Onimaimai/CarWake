.class public Lcom/eta/carwake/CarWakeHook;
.super Ljava/lang/Object;
.source "CarWakeHook.java"

# interfaces
.implements Lde/robv/android/xposed/IXposedHookLoadPackage;


# static fields
.field private static final ACTION_VA_WAKE:Ljava/lang/String; = "com.miui.voicetrigger.ACTION_VOICE_TRIGGER_START_VOICEASSIST"

.field private static final AUTO_OPEN_DEBOUNCE_MS:J = 0x4e20L

.field private static final AUTO_OPEN_DELAY_MS:J = 0xbb8L

.field private static final BLIND_PKGS:[Ljava/lang/String;

.field private static final CAR_ACTION_DOCKER_WAKE:Ljava/lang/String; = "com.miui.carlink.ACTION_DOCKER_VOICE_ICON_START_VOICE_ASSIST"

.field private static final CAR_VOICE_SERVICE:Ljava/lang/String; = "com.xiaomi.voiceassistant.VoiceService"

.field private static final CONVERSATION_GAP_MS:J = 0x1d4c0L

.field private static final DOCKER_START_GUARD_MS:J = 0x9c4L

.field private static final KEY_UCAR_CASTING:Ljava/lang/String; = "ucar_casting_state"

.field private static final MAX_SILENCE_MS:J = 0x1388L

.field private static final MUTE_FORCE_RESTORE:Ljava/lang/Runnable;

.field private static final MUTE_WATCHDOG_MS:J = 0x7530L

.field private static final PAUSE_DEBOUNCE_MS:J = 0xfa0L

.field private static final PAUSE_ON_DISCONNECT_DELAY_MS:J = 0x4b0L

.field private static final PKG_CARLINK:Ljava/lang/String; = "com.miui.carlink"

.field private static final PKG_VOICEASSIST:Ljava/lang/String; = "com.miui.voiceassist"

.field private static final PKG_VOICETRIGGER:Ljava/lang/String; = "com.miui.voicetrigger"

.field private static final PREFS_NAME:Ljava/lang/String; = "carwake_config"

.field private static final TAG:Ljava/lang/String; = "CarWake"

.field private static volatile sAppCtx:Landroid/content/Context;

.field private static volatile sCastingConnected:Z

.field private static volatile sCfgItemGapSec:I

.field private static volatile sCfgItemHomeOn:Z

.field private static volatile sCfgItemMusicOn:Z

.field private static volatile sCfgItemNavOn:Z

.field private static volatile sCfgItemPlayOn:Z

.field private static volatile sCfgKillOnDisconnect:Z

.field private static volatile sCfgPauseOnDisconnect:Z

.field private static volatile sCfgQueue:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sCfgQueueOn:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sCfgVoiceWake:Z

.field private static volatile sHomeCtx:Landroid/content/Context;

.field private static volatile sInTakeover:Z

.field private static volatile sLastAutoOpenMs:J

.field private static volatile sLastDockerStartMs:J

.field private static volatile sLastFocusLogMs:J

.field private static volatile sLastMusicPkg:Ljava/lang/String;

.field private static volatile sLastPauseAtMs:J

.field private static volatile sLastRetryMs:J

.field private static volatile sLastRoundActivityMs:J

.field private static final sMusicCards:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sMuteWatchdog:Landroid/os/Handler;

.field private static volatile sOthersPlaying:Z

.field private static volatile sPlaybackCb:Landroid/media/AudioManager$AudioPlaybackCallback;

.field private static volatile sPlaybackCbRegistered:Z

.field private static volatile sPrevMuted:[Z

.field private static volatile sRetryCount:I

.field private static volatile sRoundCount:I

.field private static volatile sSeenTts:I

.field private static volatile sSilenceCarAudio:Z

.field private static volatile sTopActivity:Landroid/app/Activity;

.field private static volatile sWindowStartMs:J

.field private static volatile sZeroMusic:I


# direct methods
.method static constructor <clinit>()V
    .locals 10

    .line 50
    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "com.miui.voiceassist"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "com.miui.voicetrigger"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    sput-object v1, Lcom/eta/carwake/CarWakeHook;->BLIND_PKGS:[Ljava/lang/String;

    .line 53
    const-wide/16 v1, 0x0

    sput-wide v1, Lcom/eta/carwake/CarWakeHook;->sLastRetryMs:J

    .line 54
    sput v3, Lcom/eta/carwake/CarWakeHook;->sRetryCount:I

    .line 56
    sput-wide v1, Lcom/eta/carwake/CarWakeHook;->sLastDockerStartMs:J

    .line 59
    sput v3, Lcom/eta/carwake/CarWakeHook;->sRoundCount:I

    .line 60
    sput-wide v1, Lcom/eta/carwake/CarWakeHook;->sLastRoundActivityMs:J

    .line 61
    sput-boolean v3, Lcom/eta/carwake/CarWakeHook;->sInTakeover:Z

    .line 64
    const/4 v5, 0x0

    sput-object v5, Lcom/eta/carwake/CarWakeHook;->sPrevMuted:[Z

    .line 66
    sput-wide v1, Lcom/eta/carwake/CarWakeHook;->sWindowStartMs:J

    .line 69
    sput-boolean v3, Lcom/eta/carwake/CarWakeHook;->sOthersPlaying:Z

    .line 70
    sput-boolean v3, Lcom/eta/carwake/CarWakeHook;->sPlaybackCbRegistered:Z

    .line 71
    sput-object v5, Lcom/eta/carwake/CarWakeHook;->sPlaybackCb:Landroid/media/AudioManager$AudioPlaybackCallback;

    .line 78
    sput-boolean v3, Lcom/eta/carwake/CarWakeHook;->sSilenceCarAudio:Z

    .line 81
    sput v3, Lcom/eta/carwake/CarWakeHook;->sZeroMusic:I

    .line 82
    sput v3, Lcom/eta/carwake/CarWakeHook;->sSeenTts:I

    .line 84
    sput-wide v1, Lcom/eta/carwake/CarWakeHook;->sLastFocusLogMs:J

    .line 88
    sput-boolean v3, Lcom/eta/carwake/CarWakeHook;->sCastingConnected:Z

    .line 90
    sput-wide v1, Lcom/eta/carwake/CarWakeHook;->sLastAutoOpenMs:J

    .line 92
    sput-object v5, Lcom/eta/carwake/CarWakeHook;->sHomeCtx:Landroid/content/Context;

    .line 99
    sput-boolean v4, Lcom/eta/carwake/CarWakeHook;->sCfgVoiceWake:Z

    .line 101
    sput-boolean v4, Lcom/eta/carwake/CarWakeHook;->sCfgItemMusicOn:Z

    .line 102
    sput-boolean v3, Lcom/eta/carwake/CarWakeHook;->sCfgItemNavOn:Z

    .line 103
    sput-boolean v3, Lcom/eta/carwake/CarWakeHook;->sCfgItemHomeOn:Z

    .line 105
    sput-boolean v4, Lcom/eta/carwake/CarWakeHook;->sCfgItemPlayOn:Z

    .line 107
    sput-boolean v3, Lcom/eta/carwake/CarWakeHook;->sCfgKillOnDisconnect:Z

    .line 109
    new-instance v6, Ljava/util/ArrayList;

    const/4 v7, 0x3

    new-array v8, v7, [Ljava/lang/String;

    const-string v9, "music"

    aput-object v9, v8, v3

    const-string v9, "home"

    aput-object v9, v8, v4

    const-string v9, "play"

    aput-object v9, v8, v0

    .line 110
    invoke-static {v8}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v8

    invoke-direct {v6, v8}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    sput-object v6, Lcom/eta/carwake/CarWakeHook;->sCfgQueue:Ljava/util/List;

    .line 111
    new-instance v6, Ljava/util/ArrayList;

    new-array v7, v7, [Ljava/lang/Boolean;

    sget-object v8, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    aput-object v8, v7, v3

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object v3, v7, v4

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    aput-object v3, v7, v0

    .line 112
    invoke-static {v7}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {v6, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    sput-object v6, Lcom/eta/carwake/CarWakeHook;->sCfgQueueOn:Ljava/util/List;

    .line 113
    const/4 v0, 0x4

    sput v0, Lcom/eta/carwake/CarWakeHook;->sCfgItemGapSec:I

    .line 115
    sput-boolean v4, Lcom/eta/carwake/CarWakeHook;->sCfgPauseOnDisconnect:Z

    .line 119
    sput-wide v1, Lcom/eta/carwake/CarWakeHook;->sLastPauseAtMs:J

    .line 122
    sput-object v5, Lcom/eta/carwake/CarWakeHook;->sAppCtx:Landroid/content/Context;

    .line 124
    sput-object v5, Lcom/eta/carwake/CarWakeHook;->sTopActivity:Landroid/app/Activity;

    .line 126
    sput-object v5, Lcom/eta/carwake/CarWakeHook;->sLastMusicPkg:Ljava/lang/String;

    .line 128
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/eta/carwake/CarWakeHook;->sMusicCards:Ljava/util/List;

    .line 1272
    sput-object v5, Lcom/eta/carwake/CarWakeHook;->sMuteWatchdog:Landroid/os/Handler;

    .line 1274
    new-instance v0, Lcom/eta/carwake/CarWakeHook$17;

    invoke-direct {v0}, Lcom/eta/carwake/CarWakeHook$17;-><init>()V

    sput-object v0, Lcom/eta/carwake/CarWakeHook;->MUTE_FORCE_RESTORE:Ljava/lang/Runnable;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Landroid/content/Context;
    .locals 1

    .line 36
    sget-object v0, Lcom/eta/carwake/CarWakeHook;->sHomeCtx:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$002(Landroid/content/Context;)Landroid/content/Context;
    .locals 0

    .line 36
    sput-object p0, Lcom/eta/carwake/CarWakeHook;->sHomeCtx:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$100()Landroid/app/Activity;
    .locals 1

    .line 36
    sget-object v0, Lcom/eta/carwake/CarWakeHook;->sTopActivity:Landroid/app/Activity;

    return-object v0
.end method

.method static synthetic access$1000(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 36
    invoke-static {p0, p1}, Lcom/eta/carwake/CarWakeHook;->pauseAllMedia(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$102(Landroid/app/Activity;)Landroid/app/Activity;
    .locals 0

    .line 36
    sput-object p0, Lcom/eta/carwake/CarWakeHook;->sTopActivity:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$1100(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 36
    invoke-static {p0, p1}, Lcom/eta/carwake/CarWakeHook;->killMusicApps(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1200(Landroid/content/Context;Ljava/lang/String;)I
    .locals 0

    .line 36
    invoke-static {p0, p1}, Lcom/eta/carwake/CarWakeHook;->sessionState(Landroid/content/Context;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic access$1300(Landroid/content/Context;)V
    .locals 0

    .line 36
    invoke-static {p0}, Lcom/eta/carwake/CarWakeHook;->playByMediaKey(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$1400(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 36
    invoke-static {p0, p1}, Lcom/eta/carwake/CarWakeHook;->sendMediaButtonToApp(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1500(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 36
    invoke-static {p0, p1}, Lcom/eta/carwake/CarWakeHook;->startMusicService(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1600(Ljava/lang/ClassLoader;Landroid/content/Context;II)V
    .locals 0

    .line 36
    invoke-static {p0, p1, p2, p3}, Lcom/eta/carwake/CarWakeHook;->runStartupAction(Ljava/lang/ClassLoader;Landroid/content/Context;II)V

    return-void
.end method

.method static synthetic access$1700()I
    .locals 1

    .line 36
    sget v0, Lcom/eta/carwake/CarWakeHook;->sCfgItemGapSec:I

    return v0
.end method

.method static synthetic access$1800(Ljava/lang/ClassLoader;Landroid/content/Context;I)V
    .locals 0

    .line 36
    invoke-static {p0, p1, p2}, Lcom/eta/carwake/CarWakeHook;->playMusicCard(Ljava/lang/ClassLoader;Landroid/content/Context;I)V

    return-void
.end method

.method static synthetic access$1900(Ljava/lang/ClassLoader;I)V
    .locals 0

    .line 36
    invoke-static {p0, p1}, Lcom/eta/carwake/CarWakeHook;->ensureHomeFragment(Ljava/lang/ClassLoader;I)V

    return-void
.end method

.method static synthetic access$200(Ljava/lang/Object;)V
    .locals 0

    .line 36
    invoke-static {p0}, Lcom/eta/carwake/CarWakeHook;->noteMusicCard(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$2000()V
    .locals 0

    .line 36
    invoke-static {}, Lcom/eta/carwake/CarWakeHook;->restoreOthers()V

    return-void
.end method

.method static synthetic access$2100()Z
    .locals 1

    .line 36
    sget-boolean v0, Lcom/eta/carwake/CarWakeHook;->sOthersPlaying:Z

    return v0
.end method

.method static synthetic access$2102(Z)Z
    .locals 0

    .line 36
    sput-boolean p0, Lcom/eta/carwake/CarWakeHook;->sOthersPlaying:Z

    return p0
.end method

.method static synthetic access$2200()Z
    .locals 1

    .line 36
    sget-boolean v0, Lcom/eta/carwake/CarWakeHook;->sCfgVoiceWake:Z

    return v0
.end method

.method static synthetic access$2300()Landroid/content/Intent;
    .locals 1

    .line 36
    invoke-static {}, Lcom/eta/carwake/CarWakeHook;->buildDockerIntent()Landroid/content/Intent;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$2400()V
    .locals 0

    .line 36
    invoke-static {}, Lcom/eta/carwake/CarWakeHook;->muteOthers()V

    return-void
.end method

.method static synthetic access$2500()Z
    .locals 1

    .line 36
    sget-boolean v0, Lcom/eta/carwake/CarWakeHook;->sSilenceCarAudio:Z

    return v0
.end method

.method static synthetic access$2600()J
    .locals 2

    .line 36
    sget-wide v0, Lcom/eta/carwake/CarWakeHook;->sWindowStartMs:J

    return-wide v0
.end method

.method static synthetic access$2708()I
    .locals 2

    .line 36
    sget v0, Lcom/eta/carwake/CarWakeHook;->sZeroMusic:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Lcom/eta/carwake/CarWakeHook;->sZeroMusic:I

    return v0
.end method

.method static synthetic access$2808()I
    .locals 2

    .line 36
    sget v0, Lcom/eta/carwake/CarWakeHook;->sSeenTts:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Lcom/eta/carwake/CarWakeHook;->sSeenTts:I

    return v0
.end method

.method static synthetic access$2900()J
    .locals 2

    .line 36
    sget-wide v0, Lcom/eta/carwake/CarWakeHook;->sLastRetryMs:J

    return-wide v0
.end method

.method static synthetic access$2902(J)J
    .locals 0

    .line 36
    sput-wide p0, Lcom/eta/carwake/CarWakeHook;->sLastRetryMs:J

    return-wide p0
.end method

.method static synthetic access$3000()I
    .locals 1

    .line 36
    sget v0, Lcom/eta/carwake/CarWakeHook;->sRetryCount:I

    return v0
.end method

.method static synthetic access$3002(I)I
    .locals 0

    .line 36
    sput p0, Lcom/eta/carwake/CarWakeHook;->sRetryCount:I

    return p0
.end method

.method static synthetic access$3008()I
    .locals 2

    .line 36
    sget v0, Lcom/eta/carwake/CarWakeHook;->sRetryCount:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Lcom/eta/carwake/CarWakeHook;->sRetryCount:I

    return v0
.end method

.method static synthetic access$302(Landroid/content/Context;)Landroid/content/Context;
    .locals 0

    .line 36
    sput-object p0, Lcom/eta/carwake/CarWakeHook;->sAppCtx:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$3100()J
    .locals 2

    .line 36
    sget-wide v0, Lcom/eta/carwake/CarWakeHook;->sLastDockerStartMs:J

    return-wide v0
.end method

.method static synthetic access$3102(J)J
    .locals 0

    .line 36
    sput-wide p0, Lcom/eta/carwake/CarWakeHook;->sLastDockerStartMs:J

    return-wide p0
.end method

.method static synthetic access$3200()Z
    .locals 1

    .line 36
    sget-boolean v0, Lcom/eta/carwake/CarWakeHook;->sInTakeover:Z

    return v0
.end method

.method static synthetic access$3202(Z)Z
    .locals 0

    .line 36
    sput-boolean p0, Lcom/eta/carwake/CarWakeHook;->sInTakeover:Z

    return p0
.end method

.method static synthetic access$3300()I
    .locals 1

    .line 36
    sget v0, Lcom/eta/carwake/CarWakeHook;->sRoundCount:I

    return v0
.end method

.method static synthetic access$3302(I)I
    .locals 0

    .line 36
    sput p0, Lcom/eta/carwake/CarWakeHook;->sRoundCount:I

    return p0
.end method

.method static synthetic access$3400()J
    .locals 2

    .line 36
    sget-wide v0, Lcom/eta/carwake/CarWakeHook;->sLastRoundActivityMs:J

    return-wide v0
.end method

.method static synthetic access$3402(J)J
    .locals 0

    .line 36
    sput-wide p0, Lcom/eta/carwake/CarWakeHook;->sLastRoundActivityMs:J

    return-wide p0
.end method

.method static synthetic access$400()V
    .locals 0

    .line 36
    invoke-static {}, Lcom/eta/carwake/CarWakeHook;->reloadPrefs()V

    return-void
.end method

.method static synthetic access$500()Landroid/os/Handler;
    .locals 1

    .line 36
    invoke-static {}, Lcom/eta/carwake/CarWakeHook;->watchdog()Landroid/os/Handler;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$600()Z
    .locals 1

    .line 36
    sget-boolean v0, Lcom/eta/carwake/CarWakeHook;->sCastingConnected:Z

    return v0
.end method

.method static synthetic access$602(Z)Z
    .locals 0

    .line 36
    sput-boolean p0, Lcom/eta/carwake/CarWakeHook;->sCastingConnected:Z

    return p0
.end method

.method static synthetic access$700(Ljava/lang/ClassLoader;Landroid/content/Context;Landroid/os/Handler;)V
    .locals 0

    .line 36
    invoke-static {p0, p1, p2}, Lcom/eta/carwake/CarWakeHook;->scheduleStartupQueue(Ljava/lang/ClassLoader;Landroid/content/Context;Landroid/os/Handler;)V

    return-void
.end method

.method static synthetic access$800(Landroid/content/Context;Landroid/os/Handler;)V
    .locals 0

    .line 36
    invoke-static {p0, p1}, Lcom/eta/carwake/CarWakeHook;->schedulePauseOnDisconnect(Landroid/content/Context;Landroid/os/Handler;)V

    return-void
.end method

.method static synthetic access$900(Ljava/lang/String;)V
    .locals 0

    .line 36
    invoke-static {p0}, Lcom/eta/carwake/CarWakeHook;->onCastTeardown(Ljava/lang/String;)V

    return-void
.end method

.method private static actionName(I)Ljava/lang/String;
    .locals 0

    .line 870
    packed-switch p0, :pswitch_data_0

    .line 877
    const-string p0, "?"

    return-object p0

    .line 876
    :pswitch_0
    const-string p0, "next"

    return-object p0

    .line 875
    :pswitch_1
    const-string p0, "prev"

    return-object p0

    .line 874
    :pswitch_2
    const-string p0, "play"

    return-object p0

    .line 873
    :pswitch_3
    const-string p0, "home"

    return-object p0

    .line 872
    :pswitch_4
    const-string p0, "nav"

    return-object p0

    .line 871
    :pswitch_5
    const-string p0, "music"

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static applyConfig(ZZZZZLjava/lang/String;Ljava/lang/String;IZZLjava/lang/String;)V
    .locals 4

    .line 228
    sput-boolean p0, Lcom/eta/carwake/CarWakeHook;->sCfgVoiceWake:Z

    .line 229
    sput-boolean p1, Lcom/eta/carwake/CarWakeHook;->sCfgItemMusicOn:Z

    .line 230
    sput-boolean p2, Lcom/eta/carwake/CarWakeHook;->sCfgItemNavOn:Z

    .line 231
    sput-boolean p3, Lcom/eta/carwake/CarWakeHook;->sCfgItemHomeOn:Z

    .line 232
    sput-boolean p4, Lcom/eta/carwake/CarWakeHook;->sCfgItemPlayOn:Z

    .line 233
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 234
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 235
    const-string p2, "play"

    const-string p3, "music"

    const/4 p4, 0x1

    if-eqz p5, :cond_5

    .line 236
    const-string v0, ","

    invoke-virtual {p5, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p5

    .line 237
    const/4 v1, 0x0

    if-nez p6, :cond_0

    new-array p6, v1, [Ljava/lang/String;

    goto :goto_0

    :cond_0
    invoke-virtual {p6, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p6

    .line 238
    :goto_0
    move v0, v1

    :goto_1
    array-length v2, p5

    if-ge v0, v2, :cond_5

    .line 239
    aget-object v2, p5, v0

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 240
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_1

    goto :goto_4

    .line 241
    :cond_1
    invoke-interface {p0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 242
    invoke-virtual {p3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "prev"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "next"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_2

    :cond_2
    move v2, v1

    goto :goto_3

    :cond_3
    :goto_2
    move v2, p4

    .line 243
    :goto_3
    array-length v3, p6

    if-ge v0, v3, :cond_4

    const-string v2, "1"

    aget-object v3, p6, v0

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    :cond_4
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 238
    :goto_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 246
    :cond_5
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p5

    if-eqz p5, :cond_6

    .line 247
    invoke-interface {p0, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 248
    const-string p3, "home"

    invoke-interface {p0, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 249
    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 250
    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 251
    sget-object p2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 252
    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 254
    :cond_6
    sput-object p0, Lcom/eta/carwake/CarWakeHook;->sCfgQueue:Ljava/util/List;

    .line 255
    sput-object p1, Lcom/eta/carwake/CarWakeHook;->sCfgQueueOn:Ljava/util/List;

    .line 256
    sput p7, Lcom/eta/carwake/CarWakeHook;->sCfgItemGapSec:I

    .line 257
    sget p1, Lcom/eta/carwake/CarWakeHook;->sCfgItemGapSec:I

    if-ge p1, p4, :cond_7

    sput p4, Lcom/eta/carwake/CarWakeHook;->sCfgItemGapSec:I

    .line 258
    :cond_7
    sget p1, Lcom/eta/carwake/CarWakeHook;->sCfgItemGapSec:I

    const/16 p2, 0x3c

    if-le p1, p2, :cond_8

    sput p2, Lcom/eta/carwake/CarWakeHook;->sCfgItemGapSec:I

    .line 259
    :cond_8
    sput-boolean p8, Lcom/eta/carwake/CarWakeHook;->sCfgPauseOnDisconnect:Z

    .line 260
    sput-boolean p9, Lcom/eta/carwake/CarWakeHook;->sCfgKillOnDisconnect:Z

    .line 261
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "CarWake: prefs loaded("

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "): voiceWake="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget-boolean p2, Lcom/eta/carwake/CarWakeHook;->sCfgVoiceWake:Z

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " queue="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " on="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object p1, Lcom/eta/carwake/CarWakeHook;->sCfgQueueOn:Ljava/util/List;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " legacy(music="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-boolean p1, Lcom/eta/carwake/CarWakeHook;->sCfgItemMusicOn:Z

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ",nav="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-boolean p1, Lcom/eta/carwake/CarWakeHook;->sCfgItemNavOn:Z

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ",home="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-boolean p1, Lcom/eta/carwake/CarWakeHook;->sCfgItemHomeOn:Z

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ",play="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-boolean p1, Lcom/eta/carwake/CarWakeHook;->sCfgItemPlayOn:Z

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ") gap="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget p1, Lcom/eta/carwake/CarWakeHook;->sCfgItemGapSec:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "s pauseOnDisconnect="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-boolean p1, Lcom/eta/carwake/CarWakeHook;->sCfgPauseOnDisconnect:Z

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " killOnDisconnect="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-boolean p1, Lcom/eta/carwake/CarWakeHook;->sCfgKillOnDisconnect:Z

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 268
    return-void
.end method

.method public static buildDockerIntent()Landroid/content/Intent;
    .locals 4

    .line 1295
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 1296
    const-string v1, "com.miui.carlink"

    const-string v2, "com.xiaomi.voiceassistant.VoiceService"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1297
    const-string v1, "com.miui.carlink.ACTION_DOCKER_VOICE_ICON_START_VOICE_ASSIST"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 1298
    const-string v1, "fromTV"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 1299
    const-string v1, "isCloseMic"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 1300
    const-string v1, "queryOrigin"

    const-string v3, "VoiceButtonAtDocker"

    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1301
    const-string v1, "disableVad"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 1302
    const-string v1, "need_tts"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 1303
    return-object v0
.end method

.method private static clickDockHome(I)Z
    .locals 4

    .line 1002
    sget-object v0, Lcom/eta/carwake/CarWakeHook;->sTopActivity:Landroid/app/Activity;

    .line 1003
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 1004
    const-string p0, "CarWake: home: no top activity, skip dock click"

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 1005
    return v1

    .line 1007
    :cond_0
    nop

    .line 1009
    const/4 v2, 0x0

    :try_start_0
    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v3

    if-eqz v3, :cond_1

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/Window;->peekDecorView()Landroid/view/View;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1011
    :cond_1
    goto :goto_0

    .line 1010
    :catchall_0
    move-exception v3

    .line 1012
    :goto_0
    if-nez v2, :cond_2

    .line 1014
    const v3, 0x1020002

    :try_start_1
    invoke-virtual {v0, v3}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1016
    goto :goto_1

    .line 1015
    :catchall_1
    move-exception v3

    .line 1018
    :cond_2
    :goto_1
    if-nez v2, :cond_3

    .line 1019
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CarWake: home: decorView null in "

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 1020
    return v1

    .line 1022
    :cond_3
    invoke-static {v2, v1}, Lcom/eta/carwake/CarWakeHook;->findHomeView(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    .line 1023
    if-nez v2, :cond_4

    .line 1024
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CarWake: home: HomeView not found in "

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 1025
    return v1

    .line 1027
    :cond_4
    const-string v3, "i"

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v2, v3, v1}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 1028
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CarWake: queue step "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v2, 0x1

    add-int/2addr p0, v2

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, ": clicked dock home in "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 1029
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1028
    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 1030
    return v2
.end method

.method private static describeQueue([I)Ljava/lang/String;
    .locals 3

    .line 861
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 862
    const/4 v1, 0x0

    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    .line 863
    if-lez v1, :cond_0

    const-string v2, " -> "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 864
    :cond_0
    aget v2, p0, v1

    invoke-static {v2}, Lcom/eta/carwake/CarWakeHook;->actionName(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 862
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 866
    :cond_1
    const-string p0, "]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static ensureHomeFragment(Ljava/lang/ClassLoader;I)V
    .locals 6

    .line 1051
    const-string v0, "home_card_v2_fragment"

    const-string v1, "CarWake: home ensure#"

    :try_start_0
    const-string v2, "com.carwith.launcher.ams.UCarFragmentManager"

    invoke-static {v2, p0}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 1053
    const-string v2, "getmActiveFragmentTag"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {p0, v2, v3}, Lde/robv/android/xposed/XposedHelpers;->callStaticMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 1054
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    .line 1055
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ": active="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1056
    if-eqz v3, :cond_0

    const-string v4, " (already home)"

    goto :goto_0

    :cond_0
    const-string v4, " -> jumpTo home"

    :goto_0
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1055
    invoke-static {v2}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 1057
    if-nez v3, :cond_1

    .line 1058
    const-string v2, "jumpTo"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {p0, v2, v0}, Lde/robv/android/xposed/XposedHelpers;->callStaticMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1062
    :cond_1
    goto :goto_1

    .line 1060
    :catchall_0
    move-exception p0

    .line 1061
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " failed: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 1063
    :goto_1
    return-void
.end method

.method private static ensurePlaybackWatch(Landroid/content/Context;Landroid/media/AudioManager;)V
    .locals 2

    .line 1308
    sget-boolean v0, Lcom/eta/carwake/CarWakeHook;->sPlaybackCbRegistered:Z

    if-eqz v0, :cond_0

    return-void

    .line 1310
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    iget p0, p0, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 1311
    new-instance v0, Lcom/eta/carwake/CarWakeHook$18;

    invoke-direct {v0, p0}, Lcom/eta/carwake/CarWakeHook$18;-><init>(I)V

    sput-object v0, Lcom/eta/carwake/CarWakeHook;->sPlaybackCb:Landroid/media/AudioManager$AudioPlaybackCallback;

    .line 1326
    invoke-static {}, Lcom/eta/carwake/CarWakeHook;->watchdog()Landroid/os/Handler;

    move-result-object v0

    .line 1327
    if-eqz v0, :cond_1

    .line 1328
    sget-object v1, Lcom/eta/carwake/CarWakeHook;->sPlaybackCb:Landroid/media/AudioManager$AudioPlaybackCallback;

    invoke-virtual {p1, v1, v0}, Landroid/media/AudioManager;->registerAudioPlaybackCallback(Landroid/media/AudioManager$AudioPlaybackCallback;Landroid/os/Handler;)V

    goto :goto_0

    .line 1330
    :cond_1
    sget-object v0, Lcom/eta/carwake/CarWakeHook;->sPlaybackCb:Landroid/media/AudioManager$AudioPlaybackCallback;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/media/AudioManager;->registerAudioPlaybackCallback(Landroid/media/AudioManager$AudioPlaybackCallback;Landroid/os/Handler;)V

    .line 1332
    :goto_0
    const/4 p1, 0x1

    sput-boolean p1, Lcom/eta/carwake/CarWakeHook;->sPlaybackCbRegistered:Z

    .line 1333
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "CarWake: playback watcher registered (selfUid="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1336
    goto :goto_1

    .line 1334
    :catchall_0
    move-exception p0

    .line 1335
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "CarWake: playback watcher failed: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 1337
    :goto_1
    return-void
.end method

.method private static findHomeView(Landroid/view/View;I)Landroid/view/View;
    .locals 5

    .line 1035
    const/4 v0, 0x0

    if-eqz p0, :cond_4

    const/16 v1, 0x28

    if-le p1, v1, :cond_0

    goto :goto_1

    .line 1036
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "com.carwith.launcher.docker.home.HomeView"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-object p0

    .line 1037
    :cond_1
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_3

    .line 1038
    check-cast p0, Landroid/view/ViewGroup;

    .line 1039
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    .line 1040
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_3

    .line 1041
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    add-int/lit8 v4, p1, 0x1

    invoke-static {v3, v4}, Lcom/eta/carwake/CarWakeHook;->findHomeView(Landroid/view/View;I)Landroid/view/View;

    move-result-object v3

    .line 1042
    if-eqz v3, :cond_2

    return-object v3

    .line 1040
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1045
    :cond_3
    return-object v0

    .line 1035
    :cond_4
    :goto_1
    return-object v0
.end method

.method private static installAutoOpenMusic(Ljava/lang/ClassLoader;)V
    .locals 5

    .line 272
    const-string v0, "onAttachedToWindow"

    const-string v1, "onResume"

    invoke-static {}, Lcom/eta/carwake/CarWakeHook;->reloadPrefs()V

    .line 275
    :try_start_0
    const-string v2, "com.carwith.launcher.home.HomeActivity"

    invoke-static {v2, p0}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    .line 276
    new-instance v3, Lcom/eta/carwake/CarWakeHook$1;

    invoke-direct {v3}, Lcom/eta/carwake/CarWakeHook$1;-><init>()V

    invoke-static {v2, v1, v3}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 284
    goto :goto_0

    .line 282
    :catchall_0
    move-exception v2

    .line 283
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "CarWake: HomeActivity hook failed (will use app context): "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 288
    :goto_0
    :try_start_1
    const-class v2, Landroid/app/Activity;

    new-instance v3, Lcom/eta/carwake/CarWakeHook$2;

    invoke-direct {v3}, Lcom/eta/carwake/CarWakeHook$2;-><init>()V

    invoke-static {v2, v1, v3}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 294
    const-class v1, Landroid/app/Activity;

    const-string v2, "onPause"

    new-instance v3, Lcom/eta/carwake/CarWakeHook$3;

    invoke-direct {v3}, Lcom/eta/carwake/CarWakeHook$3;-><init>()V

    invoke-static {v1, v2, v3}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 302
    goto :goto_1

    .line 300
    :catchall_1
    move-exception v1

    .line 301
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "CarWake: Activity tracking hook failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 307
    :goto_1
    :try_start_2
    const-string v1, "com.carwith.launcher.card.v2.widget.BaseMusicView"

    invoke-static {v1, p0}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 309
    new-instance v2, Lcom/eta/carwake/CarWakeHook$4;

    invoke-direct {v2}, Lcom/eta/carwake/CarWakeHook$4;-><init>()V

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v0, v2}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 315
    const-string v1, "CarWake: BaseMusicView attach hook installed"

    invoke-static {v1}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 318
    goto :goto_2

    .line 316
    :catchall_2
    move-exception v1

    .line 317
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "CarWake: BaseMusicView hook failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 320
    :goto_2
    :try_start_3
    const-string v1, "com.carwith.launcher.card.CardMusicView"

    invoke-static {v1, p0}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 322
    new-instance v2, Lcom/eta/carwake/CarWakeHook$5;

    invoke-direct {v2}, Lcom/eta/carwake/CarWakeHook$5;-><init>()V

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v0, v2}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 328
    const-string v0, "CarWake: CardMusicView attach hook installed"

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 331
    goto :goto_3

    .line 329
    :catchall_3
    move-exception v0

    .line 330
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CarWake: CardMusicView hook failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 334
    :goto_3
    const-class v0, Landroid/content/Context;

    new-instance v1, Lcom/eta/carwake/CarWakeHook$6;

    invoke-direct {v1, p0}, Lcom/eta/carwake/CarWakeHook$6;-><init>(Ljava/lang/ClassLoader;)V

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "android.app.Application"

    const/4 v2, 0x0

    const-string v3, "attach"

    invoke-static {v1, v2, v3, v0}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 387
    :try_start_4
    const-string v0, "e5.b"

    invoke-static {v0, p0}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 388
    const-string v0, "u"

    new-instance v1, Lcom/eta/carwake/CarWakeHook$7;

    invoke-direct {v1}, Lcom/eta/carwake/CarWakeHook$7;-><init>()V

    invoke-static {p0, v0, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 399
    const-string p0, "CarWake: cast teardown pause hook installed"

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 402
    goto :goto_4

    .line 400
    :catchall_4
    move-exception p0

    .line 401
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CarWake: cast teardown hook failed (ignored): "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 403
    :goto_4
    return-void
.end method

.method private static killMusicApps(Landroid/content/Context;Ljava/lang/String;)V
    .locals 9

    .line 1192
    :try_start_0
    invoke-static {}, Lcom/eta/carwake/CarWakeHook;->reloadPrefs()V

    .line 1193
    sget-boolean v0, Lcom/eta/carwake/CarWakeHook;->sCfgKillOnDisconnect:Z

    if-nez v0, :cond_0

    return-void

    .line 1194
    :cond_0
    const-string v0, "media_session"

    .line 1196
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/session/MediaSessionManager;

    .line 1198
    const/4 v1, 0x0

    if-nez v0, :cond_1

    move-object v0, v1

    goto :goto_0

    :cond_1
    invoke-virtual {v0, v1}, Landroid/media/session/MediaSessionManager;->getActiveSessions(Landroid/content/ComponentName;)Ljava/util/List;

    move-result-object v0

    .line 1199
    :goto_0
    new-instance v2, Ljava/util/LinkedHashSet;

    invoke-direct {v2}, Ljava/util/LinkedHashSet;-><init>()V

    .line 1200
    if-eqz v0, :cond_5

    .line 1201
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/media/session/MediaController;

    .line 1202
    if-nez v3, :cond_3

    goto :goto_1

    .line 1203
    :cond_3
    invoke-virtual {v3}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 1204
    if-eqz v3, :cond_2

    const-string v4, "com.miui.carlink"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    const-string v4, "android"

    .line 1205
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    const-string v4, "com.android.systemui"

    .line 1206
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    const-string v4, "com.android.server.telecom"

    .line 1207
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    const-string v4, "com.miui."

    .line 1208
    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_4

    goto :goto_1

    .line 1209
    :cond_4
    invoke-virtual {v2, v3}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 1210
    invoke-static {p0, v3}, Lcom/eta/carwake/CarWakeHook;->rememberMusicPkg(Landroid/content/Context;Ljava/lang/String;)V

    .line 1211
    goto :goto_1

    .line 1214
    :cond_5
    invoke-virtual {v2}, Ljava/util/LinkedHashSet;->isEmpty()Z

    move-result v0

    const/4 v3, 0x0

    if-eqz v0, :cond_9

    .line 1215
    sget-object v0, Lcom/eta/carwake/CarWakeHook;->sMusicCards:Ljava/util/List;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    .line 1216
    :try_start_1
    sget-object v4, Lcom/eta/carwake/CarWakeHook;->sMusicCards:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_8

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 1217
    invoke-static {v5}, Lcom/eta/carwake/CarWakeHook;->musicControllerOf(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1218
    if-nez v5, :cond_6

    goto :goto_2

    .line 1220
    :cond_6
    :try_start_2
    const-string v6, "B"

    new-array v7, v3, [Ljava/lang/Object;

    invoke-static {v5, v6, v7}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 1221
    if-eqz v5, :cond_7

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_7

    const-string v6, "com.miui.carlink"

    .line 1222
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_7

    const-string v6, "com.android.server.telecom"

    .line 1223
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_7

    const-string v6, "com.miui."

    .line 1224
    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_7

    invoke-virtual {v2, v5}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1226
    :cond_7
    goto :goto_3

    .line 1225
    :catchall_0
    move-exception v5

    .line 1227
    :goto_3
    goto :goto_2

    .line 1228
    :cond_8
    :try_start_3
    monitor-exit v0

    goto :goto_4

    :catchall_1
    move-exception p0

    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    throw p0

    .line 1230
    :cond_9
    :goto_4
    invoke-virtual {v2}, Ljava/util/LinkedHashSet;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 1231
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "CarWake: kill("

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "): no media app to kill"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 1232
    return-void

    .line 1234
    :cond_a
    const-string v0, "activity"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_6

    .line 1235
    nop

    .line 1237
    const/4 v0, 0x1

    :try_start_5
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "forceStopPackage"

    new-array v6, v0, [Ljava/lang/Class;

    const-class v7, Ljava/lang/String;

    aput-object v7, v6, v3

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 1244
    goto :goto_5

    .line 1238
    :catchall_2
    move-exception v4

    .line 1240
    :try_start_6
    const-class v4, Landroid/app/ActivityManager;

    const-string v5, "forceStopPackage"

    new-array v6, v0, [Ljava/lang/Class;

    const-class v7, Ljava/lang/String;

    aput-object v7, v6, v3

    .line 1241
    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 1243
    goto :goto_5

    .line 1242
    :catchall_3
    move-exception v4

    .line 1245
    :goto_5
    :try_start_7
    invoke-virtual {v2}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_6
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    .line 1246
    nop

    .line 1247
    if-eqz v1, :cond_b

    .line 1249
    :try_start_8
    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v1, p0, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 1250
    nop

    .line 1253
    move v5, v0

    goto :goto_7

    .line 1251
    :catchall_4
    move-exception v5

    .line 1252
    :try_start_9
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "CarWake: forceStop failed("

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "): "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    .line 1255
    :cond_b
    move v5, v3

    :goto_7
    if-nez v5, :cond_c

    .line 1257
    :try_start_a
    move-object v6, p0

    check-cast v6, Landroid/app/ActivityManager;

    invoke-virtual {v6, v4}, Landroid/app/ActivityManager;->killBackgroundProcesses(Ljava/lang/String;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    .line 1258
    nop

    .line 1261
    move v5, v0

    goto :goto_8

    .line 1259
    :catchall_5
    move-exception v6

    .line 1260
    :try_start_b
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "CarWake: killBackground failed("

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "): "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 1263
    :cond_c
    :goto_8
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "CarWake: kill("

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ") "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " -> "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 1264
    if-eqz v5, :cond_d

    const-string v5, "done"

    goto :goto_9

    :cond_d
    const-string v5, "failed"

    :goto_9
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1263
    invoke-static {v4}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    .line 1265
    goto/16 :goto_6

    .line 1268
    :cond_e
    goto :goto_a

    .line 1266
    :catchall_6
    move-exception p0

    .line 1267
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "CarWake: killMusicApps failed: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 1269
    :goto_a
    return-void
.end method

.method private static lastMusicPkg(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    .line 485
    sget-object v0, Lcom/eta/carwake/CarWakeHook;->sLastMusicPkg:Ljava/lang/String;

    .line 486
    if-nez v0, :cond_0

    if-eqz p0, :cond_0

    .line 488
    :try_start_0
    const-string v1, "carwake"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "last_music_pkg"

    const/4 v2, 0x0

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 489
    sput-object v0, Lcom/eta/carwake/CarWakeHook;->sLastMusicPkg:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 491
    goto :goto_0

    .line 490
    :catchall_0
    move-exception p0

    .line 493
    :cond_0
    :goto_0
    return-object v0
.end method

.method private static loadConfigFromProvider()Landroid/os/Bundle;
    .locals 4

    .line 190
    sget-object v0, Lcom/eta/carwake/CarWakeHook;->sAppCtx:Landroid/content/Context;

    .line 191
    if-nez v0, :cond_0

    invoke-static {}, Landroid/app/AndroidAppHelper;->currentApplication()Landroid/app/Application;

    move-result-object v0

    .line 192
    :cond_0
    const/4 v1, 0x0

    if-nez v0, :cond_1

    return-object v1

    .line 193
    :cond_1
    invoke-static {v0}, Lcom/eta/carwake/CarWakeHook;->logProviderInfo(Landroid/content/Context;)V

    .line 195
    :try_start_0
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v2, "content://com.eta.carwake.config"

    .line 196
    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    const-string v3, "get"

    .line 195
    invoke-virtual {v0, v2, v3, v1, v1}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 198
    :catchall_0
    move-exception v0

    .line 199
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "CarWake: provider call error: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 200
    return-object v1
.end method

.method private static logProviderInfo(Landroid/content/Context;)V
    .locals 5

    .line 207
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-string v0, "com.eta.carwake"

    const/16 v1, 0x8

    invoke-virtual {p0, v0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 209
    iget-object v0, p0, Landroid/content/pm/PackageInfo;->providers:[Landroid/content/pm/ProviderInfo;

    if-nez v0, :cond_0

    .line 210
    const-string p0, "CarWake: pm sees no providers"

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 211
    return-void

    .line 213
    :cond_0
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->providers:[Landroid/content/pm/ProviderInfo;

    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p0, v1

    .line 214
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "CarWake: pm provider "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v2, Landroid/content/pm/ProviderInfo;->name:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " exported="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-boolean v4, v2, Landroid/content/pm/ProviderInfo;->exported:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " enabled="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-boolean v4, v2, Landroid/content/pm/ProviderInfo;->enabled:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " auth="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v2, Landroid/content/pm/ProviderInfo;->authority:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " grantUri="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-boolean v2, v2, Landroid/content/pm/ProviderInfo;->grantUriPermissions:Z

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 213
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 220
    :cond_1
    goto :goto_1

    .line 218
    :catchall_0
    move-exception p0

    .line 219
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CarWake: pm query failed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 221
    :goto_1
    return-void
.end method

.method private static musicControllerOf(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 499
    :try_start_0
    const-string v0, "b"

    invoke-static {p0, v0}, Lde/robv/android/xposed/XposedHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 500
    :catchall_0
    move-exception v0

    .line 502
    :try_start_1
    const-string v0, "s"

    invoke-static {p0, v0}, Lde/robv/android/xposed/XposedHelpers;->getObjectField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-object p0

    .line 503
    :catchall_1
    move-exception p0

    .line 504
    const/4 p0, 0x0

    return-object p0
.end method

.method private static declared-synchronized muteOthers()V
    .locals 5

    const-class v0, Lcom/eta/carwake/CarWakeHook;

    monitor-enter v0

    .line 1340
    :try_start_0
    sget-object v1, Lcom/eta/carwake/CarWakeHook;->sPrevMuted:[Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    .line 1341
    :cond_0
    :try_start_1
    invoke-static {}, Landroid/app/AndroidAppHelper;->currentApplication()Landroid/app/Application;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1342
    if-nez v1, :cond_1

    monitor-exit v0

    return-void

    .line 1344
    :cond_1
    :try_start_2
    const-string v2, "audio"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/media/AudioManager;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1345
    if-nez v2, :cond_2

    monitor-exit v0

    return-void

    .line 1346
    :cond_2
    :try_start_3
    invoke-static {v1, v2}, Lcom/eta/carwake/CarWakeHook;->ensurePlaybackWatch(Landroid/content/Context;Landroid/media/AudioManager;)V

    .line 1348
    const/4 v1, 0x1

    sput-boolean v1, Lcom/eta/carwake/CarWakeHook;->sSilenceCarAudio:Z

    .line 1349
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    sput-wide v1, Lcom/eta/carwake/CarWakeHook;->sWindowStartMs:J

    .line 1350
    const/4 v1, 0x0

    new-array v1, v1, [Z

    sput-object v1, Lcom/eta/carwake/CarWakeHook;->sPrevMuted:[Z

    .line 1351
    invoke-static {}, Lcom/eta/carwake/CarWakeHook;->watchdog()Landroid/os/Handler;

    move-result-object v1

    .line 1352
    if-eqz v1, :cond_3

    .line 1353
    sget-object v2, Lcom/eta/carwake/CarWakeHook;->MUTE_FORCE_RESTORE:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1354
    sget-object v2, Lcom/eta/carwake/CarWakeHook;->MUTE_FORCE_RESTORE:Ljava/lang/Runnable;

    const-wide/16 v3, 0x7530

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1356
    :cond_3
    const-string v1, "CarWake: listening starts, other audio muted"

    invoke-static {v1}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 1359
    goto :goto_0

    .line 1357
    :catchall_0
    move-exception v1

    .line 1358
    :try_start_4
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "CarWake: muteOthers failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 1360
    :goto_0
    monitor-exit v0

    return-void

    .line 1339
    :catchall_1
    move-exception v1

    :try_start_5
    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    throw v1
.end method

.method private static noteMusicCard(Ljava/lang/Object;)V
    .locals 4

    .line 450
    sget-object v0, Lcom/eta/carwake/CarWakeHook;->sMusicCards:Ljava/util/List;

    monitor-enter v0

    .line 451
    :try_start_0
    sget-object v1, Lcom/eta/carwake/CarWakeHook;->sMusicCards:Ljava/util/List;

    invoke-interface {v1, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    .line 452
    :cond_0
    sget-object v1, Lcom/eta/carwake/CarWakeHook;->sMusicCards:Ljava/util/List;

    invoke-interface {v1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 453
    :goto_0
    sget-object v1, Lcom/eta/carwake/CarWakeHook;->sMusicCards:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/16 v2, 0x8

    const/4 v3, 0x0

    if-le v1, v2, :cond_1

    sget-object v1, Lcom/eta/carwake/CarWakeHook;->sMusicCards:Ljava/util/List;

    invoke-interface {v1, v3}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_0

    .line 454
    :cond_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 455
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CarWake: music card attached: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 458
    invoke-static {p0}, Lcom/eta/carwake/CarWakeHook;->musicControllerOf(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 459
    if-eqz v0, :cond_3

    .line 461
    :try_start_1
    const-string v1, "B"

    new-array v2, v3, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 462
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_2

    .line 463
    check-cast p0, Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v0}, Lcom/eta/carwake/CarWakeHook;->rememberMusicPkg(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 466
    :cond_2
    goto :goto_1

    .line 465
    :catchall_0
    move-exception p0

    .line 468
    :cond_3
    :goto_1
    return-void

    .line 454
    :catchall_1
    move-exception p0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0
.end method

.method private static onCastTeardown(Ljava/lang/String;)V
    .locals 7

    .line 408
    :try_start_0
    invoke-static {}, Lcom/eta/carwake/CarWakeHook;->reloadPrefs()V

    .line 409
    sget-boolean v0, Lcom/eta/carwake/CarWakeHook;->sCfgPauseOnDisconnect:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v1, "CarWake: cast torn down("

    if-nez v0, :cond_0

    .line 410
    :try_start_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "), pause disabled"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 411
    return-void

    .line 413
    :cond_0
    sget-object v0, Lcom/eta/carwake/CarWakeHook;->sAppCtx:Landroid/content/Context;

    if-eqz v0, :cond_1

    .line 414
    sget-object v0, Lcom/eta/carwake/CarWakeHook;->sAppCtx:Landroid/content/Context;

    goto :goto_0

    .line 415
    :cond_1
    invoke-static {}, Landroid/app/AndroidAppHelper;->currentApplication()Landroid/app/Application;

    move-result-object v0

    .line 416
    :goto_0
    if-nez v0, :cond_2

    .line 417
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "), no context"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 418
    return-void

    .line 420
    :cond_2
    const/4 v1, 0x0

    sput-boolean v1, Lcom/eta/carwake/CarWakeHook;->sCastingConnected:Z

    .line 421
    invoke-static {}, Lcom/eta/carwake/CarWakeHook;->watchdog()Landroid/os/Handler;

    move-result-object v2

    .line 422
    if-nez v2, :cond_3

    return-void

    .line 423
    :cond_3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    sput-wide v3, Lcom/eta/carwake/CarWakeHook;->sLastPauseAtMs:J

    .line 424
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "CarWake: cast surface torn down("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v3, "), pause music"

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 425
    const/4 p0, 0x3

    new-array v3, p0, [J

    fill-array-data v3, :array_0

    :goto_1
    if-ge v1, p0, :cond_4

    aget-wide v4, v3, v1

    .line 426
    new-instance v6, Lcom/eta/carwake/CarWakeHook$8;

    invoke-direct {v6, v0}, Lcom/eta/carwake/CarWakeHook$8;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v6, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 425
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 437
    :cond_4
    new-instance p0, Lcom/eta/carwake/CarWakeHook$9;

    invoke-direct {p0, v0}, Lcom/eta/carwake/CarWakeHook$9;-><init>(Landroid/content/Context;)V

    const-wide/16 v0, 0x9c4

    invoke-virtual {v2, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 445
    goto :goto_2

    .line 443
    :catchall_0
    move-exception p0

    .line 444
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CarWake: teardown pause hook error: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 446
    :goto_2
    return-void

    :array_0
    .array-data 8
        0x0
        0x384
        0x898
    .end array-data
.end method

.method private static findOpenMediaUtil(Ljava/lang/ClassLoader;)Ljava/lang/Class;
    .locals 2

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "q6.i0"

    invoke-static {v1, p0}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    :try_start_1
    const-string v1, "p6.i0"

    invoke-static {v1, p0}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method private static openMusicAppByDock(Ljava/lang/ClassLoader;Landroid/content/Context;)V
    .locals 1

    .line 766
    :try_start_0
    invoke-static {p0}, Lcom/eta/carwake/CarWakeHook;->findOpenMediaUtil(Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 767
    const-string v0, "k"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, v0, p1}, Lde/robv/android/xposed/XposedHelpers;->callStaticMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 768
    const-string p0, "CarWake: opened music app via dock link"

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 771
    goto :goto_0

    .line 769
    :catchall_0
    move-exception p0

    .line 770
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "CarWake: open music app failed: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 772
    :goto_0
    return-void
.end method

.method private static pauseAllMedia(Landroid/content/Context;Ljava/lang/String;)V
    .locals 13

    .line 1116
    const-string v0, "CarWake: pause("

    if-nez p0, :cond_0

    return-void

    .line 1117
    :cond_0
    nop

    .line 1118
    nop

    .line 1120
    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_0
    const-string v3, "media_session"

    .line 1122
    invoke-virtual {p0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/media/session/MediaSessionManager;

    .line 1123
    if-nez v3, :cond_1

    .line 1124
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "): no MediaSessionManager"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    move v5, v2

    move v6, v5

    goto/16 :goto_6

    .line 1126
    :cond_1
    nop

    .line 1127
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/media/session/MediaSessionManager;->getActiveSessions(Landroid/content/ComponentName;)Ljava/util/List;

    move-result-object v3

    .line 1128
    const/4 v4, -0x1

    if-nez v3, :cond_2

    move v5, v4

    goto :goto_0

    :cond_2
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 1129
    :goto_0
    if-eqz v3, :cond_8

    .line 1130
    :try_start_1
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    move v6, v2

    :cond_3
    :goto_1
    :try_start_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_9

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/media/session/MediaController;

    .line 1131
    if-nez v7, :cond_4

    goto :goto_1

    .line 1132
    :cond_4
    invoke-virtual {v7}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v8

    .line 1133
    invoke-virtual {v7}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v9

    .line 1134
    if-nez v9, :cond_5

    move v9, v4

    goto :goto_2

    :cond_5
    invoke-virtual {v9}, Landroid/media/session/PlaybackState;->getState()I

    move-result v9
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 1135
    :goto_2
    nop

    .line 1137
    nop

    .line 1138
    :try_start_3
    invoke-virtual {v7}, Landroid/media/session/MediaController;->getPlaybackInfo()Landroid/media/session/MediaController$PlaybackInfo;

    move-result-object v10

    .line 1139
    if-eqz v10, :cond_6

    invoke-virtual {v10}, Landroid/media/session/MediaController$PlaybackInfo;->getPlaybackType()I

    move-result v10
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_3

    :cond_6
    move v10, v4

    .line 1141
    :goto_3
    goto :goto_4

    .line 1140
    :catchall_0
    move-exception v10

    move v10, v4

    .line 1142
    :goto_4
    :try_start_4
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, ") session pkg="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " state="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " type="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 1144
    if-eq v9, v1, :cond_3

    const/4 v10, 0x7

    if-eq v9, v10, :cond_3

    if-nez v9, :cond_7

    .line 1147
    goto :goto_1

    .line 1150
    :cond_7
    :try_start_5
    invoke-virtual {v7}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object v7

    invoke-virtual {v7}, Landroid/media/session/MediaController$TransportControls;->pause()V

    .line 1151
    add-int/lit8 v6, v6, 0x1

    .line 1152
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "CarWake: paused media session: "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 1155
    goto :goto_5

    .line 1153
    :catchall_1
    move-exception v7

    .line 1154
    :try_start_6
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "CarWake: session pause failed("

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "): "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 1156
    :goto_5
    goto/16 :goto_1

    .line 1159
    :catchall_2
    move-exception v3

    goto :goto_7

    :catchall_3
    move-exception v3

    move v6, v2

    goto :goto_7

    .line 1129
    :cond_8
    move v6, v2

    .line 1161
    :cond_9
    :goto_6
    goto :goto_8

    .line 1159
    :catchall_4
    move-exception v3

    move v5, v2

    move v6, v5

    .line 1160
    :goto_7
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "CarWake: getActiveSessions failed: "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 1162
    :goto_8
    if-lez v6, :cond_a

    .line 1163
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ") done, sessions="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "/"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 1165
    return-void

    .line 1169
    :cond_a
    :try_start_7
    const-string v3, "audio"

    invoke-virtual {p0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/AudioManager;

    .line 1170
    if-nez p0, :cond_b

    return-void

    .line 1171
    :cond_b
    new-instance v3, Landroid/view/KeyEvent;

    const/16 v4, 0x7f

    invoke-direct {v3, v2, v4}, Landroid/view/KeyEvent;-><init>(II)V

    invoke-virtual {p0, v3}, Landroid/media/AudioManager;->dispatchMediaKeyEvent(Landroid/view/KeyEvent;)V

    .line 1174
    new-instance v2, Landroid/view/KeyEvent;

    invoke-direct {v2, v1, v4}, Landroid/view/KeyEvent;-><init>(II)V

    invoke-virtual {p0, v2}, Landroid/media/AudioManager;->dispatchMediaKeyEvent(Landroid/view/KeyEvent;)V

    .line 1177
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ") via media key, sessions="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    .line 1180
    goto :goto_9

    .line 1178
    :catchall_5
    move-exception p0

    .line 1179
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "CarWake: media key pause failed: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 1181
    :goto_9
    return-void
.end method

.method private static pickMusicCard()Ljava/lang/Object;
    .locals 6

    .line 511
    sget-object v0, Lcom/eta/carwake/CarWakeHook;->sMusicCards:Ljava/util/List;

    monitor-enter v0

    .line 512
    nop

    .line 513
    :try_start_0
    sget-object v1, Lcom/eta/carwake/CarWakeHook;->sMusicCards:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    move-object v3, v2

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 514
    instance-of v5, v4, Landroid/view/View;

    if-nez v5, :cond_0

    goto :goto_0

    .line 515
    :cond_0
    invoke-static {v4}, Lcom/eta/carwake/CarWakeHook;->musicControllerOf(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_1

    goto :goto_0

    .line 516
    :cond_1
    if-nez v3, :cond_2

    move-object v3, v4

    .line 517
    :cond_2
    move-object v5, v4

    check-cast v5, Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->isShown()Z

    move-result v5

    if-eqz v5, :cond_3

    monitor-exit v0

    return-object v4

    .line 518
    :cond_3
    goto :goto_0

    .line 519
    :cond_4
    if-eqz v3, :cond_5

    monitor-exit v0

    return-object v3

    .line 520
    :cond_5
    sget-object v1, Lcom/eta/carwake/CarWakeHook;->sMusicCards:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_6

    :goto_1
    goto :goto_2

    :cond_6
    sget-object v1, Lcom/eta/carwake/CarWakeHook;->sMusicCards:Ljava/util/List;

    sget-object v2, Lcom/eta/carwake/CarWakeHook;->sMusicCards:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    goto :goto_1

    :goto_2
    monitor-exit v0

    return-object v2

    .line 521
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private static playByMediaKey(Landroid/content/Context;)V
    .locals 3

    .line 751
    :try_start_0
    const-string v0, "audio"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/AudioManager;

    .line 752
    if-nez p0, :cond_0

    return-void

    .line 753
    :cond_0
    new-instance v0, Landroid/view/KeyEvent;

    const/4 v1, 0x0

    const/16 v2, 0x7e

    invoke-direct {v0, v1, v2}, Landroid/view/KeyEvent;-><init>(II)V

    invoke-virtual {p0, v0}, Landroid/media/AudioManager;->dispatchMediaKeyEvent(Landroid/view/KeyEvent;)V

    .line 755
    new-instance v0, Landroid/view/KeyEvent;

    const/4 v1, 0x1

    invoke-direct {v0, v1, v2}, Landroid/view/KeyEvent;-><init>(II)V

    invoke-virtual {p0, v0}, Landroid/media/AudioManager;->dispatchMediaKeyEvent(Landroid/view/KeyEvent;)V

    .line 757
    const-string p0, "CarWake: media key PLAY dispatched"

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 760
    goto :goto_0

    .line 758
    :catchall_0
    move-exception p0

    .line 759
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CarWake: media key PLAY failed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 761
    :goto_0
    return-void
.end method

.method private static playMusicCard(Ljava/lang/ClassLoader;Landroid/content/Context;I)V
    .locals 9

    .line 541
    invoke-static {}, Lcom/eta/carwake/CarWakeHook;->pickMusicCard()Ljava/lang/Object;

    move-result-object v0

    .line 542
    const/4 v1, 0x0

    if-nez v0, :cond_0

    move-object v2, v1

    goto :goto_0

    :cond_0
    invoke-static {v0}, Lcom/eta/carwake/CarWakeHook;->musicControllerOf(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 543
    :goto_0
    const-string v3, "B"

    const/4 v4, 0x0

    if-eqz v2, :cond_2

    .line 545
    :try_start_0
    new-array v5, v4, [Ljava/lang/Object;

    invoke-static {v2, v3, v5}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 546
    if-eqz v5, :cond_1

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_1

    invoke-static {p1, v5}, Lcom/eta/carwake/CarWakeHook;->rememberMusicPkg(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 548
    :cond_1
    goto :goto_1

    .line 547
    :catchall_0
    move-exception v5

    .line 550
    :cond_2
    :goto_1
    nop

    .line 551
    const/4 v5, 0x3

    const/4 v6, 0x1

    if-eqz v0, :cond_3

    .line 553
    new-array v7, v5, [Ljava/lang/String;

    const-string v8, "e"

    aput-object v8, v7, v4

    const-string v8, "v"

    aput-object v8, v7, v6

    const/4 v8, 0x2

    aput-object v3, v7, v8

    .line 554
    move v3, v4

    :goto_2
    if-ge v3, v5, :cond_3

    aget-object v8, v7, v3

    .line 556
    :try_start_1
    invoke-static {v0, v8}, Lde/robv/android/xposed/XposedHelpers;->getBooleanField(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 557
    goto :goto_3

    .line 558
    :catchall_1
    move-exception v8

    .line 554
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 562
    :cond_3
    move v3, v4

    :goto_3
    const-string v7, "CarWake: queue step "

    if-eqz v0, :cond_8

    if-eqz v2, :cond_8

    if-eqz v3, :cond_4

    goto/16 :goto_6

    .line 588
    :cond_4
    :try_start_2
    const-string p0, "P"

    new-array p1, v4, [Ljava/lang/Object;

    invoke-static {v2, p0, p1}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 589
    if-eqz p0, :cond_5

    const-string p1, "i"

    new-array v2, v4, [Ljava/lang/Object;

    invoke-static {p0, p1, v2}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-ne p0, v5, :cond_5

    .line 590
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    add-int/lit8 p1, p2, 0x1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ": already playing, skip"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 591
    return-void

    .line 595
    :cond_5
    goto :goto_4

    .line 593
    :catchall_2
    move-exception p0

    .line 594
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CarWake: play state read failed, click anyway: "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 596
    :goto_4
    move-object p0, v0

    check-cast p0, Landroid/view/View;

    .line 597
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const-string v2, "id"

    const-string v3, "com.miui.carlink"

    const-string v4, "music_card_play"

    invoke-virtual {p1, v4, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 598
    if-nez p1, :cond_6

    goto :goto_5

    :cond_6
    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 599
    :goto_5
    if-nez v1, :cond_7

    .line 600
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    add-int/2addr p2, v6

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ": play button not found in "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 601
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 600
    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 602
    return-void

    .line 604
    :cond_7
    invoke-virtual {v1}, Landroid/view/View;->performClick()Z

    .line 605
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    add-int/2addr p2, v6

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ": clicked music card play button on "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 606
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 605
    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 607
    return-void

    .line 563
    :cond_8
    :goto_6
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    add-int/lit8 v6, p2, 0x1

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ": play via media key (card="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 564
    if-nez v0, :cond_9

    const-string v0, "none"

    goto :goto_7

    :cond_9
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    :goto_7
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ", ctrl="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 565
    if-nez v2, :cond_a

    const-string v2, "null"

    goto :goto_8

    :cond_a
    const-string v2, "ok"

    :goto_8
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", default="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 563
    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 566
    sget-object v0, Lcom/eta/carwake/CarWakeHook;->sHomeCtx:Landroid/content/Context;

    if-eqz v0, :cond_b

    sget-object p1, Lcom/eta/carwake/CarWakeHook;->sHomeCtx:Landroid/content/Context;

    .line 567
    :cond_b
    invoke-static {p1}, Lcom/eta/carwake/CarWakeHook;->playByMediaKey(Landroid/content/Context;)V

    .line 568
    invoke-static {p0, p1}, Lcom/eta/carwake/CarWakeHook;->openMusicAppByDock(Ljava/lang/ClassLoader;Landroid/content/Context;)V

    .line 570
    invoke-static {p1}, Lcom/eta/carwake/CarWakeHook;->lastMusicPkg(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 572
    const-string v2, "com.android.server.telecom"

    if-eqz v0, :cond_c

    :try_start_3
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_d

    .line 573
    :cond_c
    const-string v3, "ma.a"

    invoke-static {v3, p0}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 574
    const-string v3, "p"

    new-array v5, v4, [Ljava/lang/Object;

    invoke-static {p0, v3, v5}, Lde/robv/android/xposed/XposedHelpers;->callStaticMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 575
    const-string v3, "o"

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {p0, v3, v4}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 576
    if-eqz p0, :cond_d

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    if-lez v3, :cond_d

    move-object v0, p0

    .line 579
    :cond_d
    goto :goto_9

    .line 578
    :catchall_3
    move-exception p0

    .line 580
    :goto_9
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_e

    goto :goto_a

    :cond_e
    move-object v1, v0

    .line 581
    :goto_a
    nop

    .line 584
    invoke-static {p1, v1, p2}, Lcom/eta/carwake/CarWakeHook;->playWithRetry(Landroid/content/Context;Ljava/lang/String;I)V

    .line 585
    return-void
.end method

.method private static playWithRetry(Landroid/content/Context;Ljava/lang/String;I)V
    .locals 10

    .line 635
    invoke-static {}, Lcom/eta/carwake/CarWakeHook;->watchdog()Landroid/os/Handler;

    move-result-object v5

    .line 636
    if-nez v5, :cond_0

    return-void

    .line 637
    :cond_0
    const/4 v7, 0x0

    filled-new-array {v7}, [I

    move-result-object v4

    .line 638
    const/4 v0, 0x1

    new-array v8, v0, [Ljava/lang/Runnable;

    .line 639
    new-instance v9, Lcom/eta/carwake/CarWakeHook$10;

    move-object v0, v9

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move-object v6, v8

    invoke-direct/range {v0 .. v6}, Lcom/eta/carwake/CarWakeHook$10;-><init>(Landroid/content/Context;Ljava/lang/String;I[ILandroid/os/Handler;[Ljava/lang/Runnable;)V

    aput-object v9, v8, v7

    .line 664
    if-eqz p1, :cond_1

    .line 665
    invoke-static {p0, p1}, Lcom/eta/carwake/CarWakeHook;->startMusicService(Landroid/content/Context;Ljava/lang/String;)V

    .line 666
    invoke-static {p0, p1}, Lcom/eta/carwake/CarWakeHook;->sendMediaButtonToApp(Landroid/content/Context;Ljava/lang/String;)V

    .line 668
    :cond_1
    invoke-static {p0}, Lcom/eta/carwake/CarWakeHook;->playByMediaKey(Landroid/content/Context;)V

    .line 669
    aget-object p0, v8, v7

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 670
    return-void
.end method

.method private static reloadPrefs()V
    .locals 35

    .line 132
    const-string v1, "kill_music_app_on_disconnect"

    const-string v2, "pause_music_on_disconnect"

    const-string v3, "item_gap_sec"

    const-string v4, "queue_items"

    const-string v5, "item_play_on"

    const-string v6, "item_home_on"

    const-string v7, "item_nav_on"

    const-string v8, "item_music_on"

    const-string v9, "voice_wake_car_xiaoai"

    const/4 v10, 0x4

    const/4 v11, 0x0

    const/4 v12, 0x1

    :try_start_0
    invoke-static {}, Lcom/eta/carwake/CarWakeHook;->loadConfigFromProvider()Landroid/os/Bundle;

    move-result-object v0

    .line 133
    if-eqz v0, :cond_0

    .line 134
    invoke-virtual {v0, v9, v12}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v13

    .line 135
    invoke-virtual {v0, v8, v12}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v14

    .line 136
    invoke-virtual {v0, v7, v11}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v15

    .line 137
    invoke-virtual {v0, v6, v11}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v16

    .line 138
    invoke-virtual {v0, v5, v12}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v17

    .line 139
    invoke-virtual {v0, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    const-string v11, "queue_on"

    .line 140
    invoke-virtual {v0, v11}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    .line 141
    invoke-virtual {v0, v3, v10}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v20

    .line 142
    invoke-virtual {v0, v2, v12}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v21

    .line 143
    const/4 v11, 0x0

    invoke-virtual {v0, v1, v11}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v22

    const-string v23, "provider"

    .line 134
    invoke-static/range {v13 .. v23}, Lcom/eta/carwake/CarWakeHook;->applyConfig(ZZZZZLjava/lang/String;Ljava/lang/String;IZZLjava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 145
    return-void

    .line 149
    :cond_0
    goto :goto_0

    .line 147
    :catchall_0
    move-exception v0

    .line 148
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "CarWake: provider read failed: "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 151
    :goto_0
    :try_start_1
    new-instance v0, Lde/robv/android/xposed/XSharedPreferences;

    const-string v11, "com.eta.carwake"

    const-string v13, "carwake_config"

    invoke-direct {v0, v11, v13}, Lde/robv/android/xposed/XSharedPreferences;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 153
    invoke-virtual {v0}, Lde/robv/android/xposed/XSharedPreferences;->makeWorldReadable()Z

    .line 154
    invoke-virtual {v0}, Lde/robv/android/xposed/XSharedPreferences;->getFile()Ljava/io/File;

    move-result-object v11

    if-eqz v11, :cond_1

    invoke-virtual {v0}, Lde/robv/android/xposed/XSharedPreferences;->getFile()Ljava/io/File;

    move-result-object v11

    invoke-virtual {v11}, Ljava/io/File;->canRead()Z

    move-result v11

    if-eqz v11, :cond_1

    .line 155
    const-string v11, "auto_open_music"

    invoke-virtual {v0, v11, v12}, Lde/robv/android/xposed/XSharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v11

    .line 156
    const-string v13, "auto_open_nav"

    const/4 v14, 0x0

    invoke-virtual {v0, v13, v14}, Lde/robv/android/xposed/XSharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v13

    .line 157
    const-string v15, "return_home_after_open"

    invoke-virtual {v0, v15, v14}, Lde/robv/android/xposed/XSharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v15

    .line 158
    invoke-virtual {v0, v9, v12}, Lde/robv/android/xposed/XSharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v24

    .line 159
    invoke-virtual {v0, v8, v11}, Lde/robv/android/xposed/XSharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v25

    .line 160
    invoke-virtual {v0, v7, v13}, Lde/robv/android/xposed/XSharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v26

    .line 161
    invoke-virtual {v0, v6, v15}, Lde/robv/android/xposed/XSharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v27

    .line 162
    invoke-virtual {v0, v5, v12}, Lde/robv/android/xposed/XSharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v28

    .line 163
    const/4 v5, 0x0

    invoke-virtual {v0, v4, v5}, Lde/robv/android/xposed/XSharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v29

    .line 165
    invoke-virtual {v0, v3, v10}, Lde/robv/android/xposed/XSharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v31

    .line 166
    invoke-virtual {v0, v2, v12}, Lde/robv/android/xposed/XSharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v32

    .line 167
    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lde/robv/android/xposed/XSharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v33

    const-string v34, "xshared"

    .line 158
    const/16 v30, 0x0

    invoke-static/range {v24 .. v34}, Lcom/eta/carwake/CarWakeHook;->applyConfig(ZZZZZLjava/lang/String;Ljava/lang/String;IZZLjava/lang/String;)V

    .line 169
    return-void

    .line 171
    :cond_1
    const-string v0, "CarWake: XSharedPreferences unreadable (private dir), using defaults"

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 174
    goto :goto_1

    .line 172
    :catchall_1
    move-exception v0

    .line 173
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CarWake: prefs load failed, using defaults: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 175
    :goto_1
    sput-boolean v12, Lcom/eta/carwake/CarWakeHook;->sCfgVoiceWake:Z

    .line 176
    sput-boolean v12, Lcom/eta/carwake/CarWakeHook;->sCfgItemMusicOn:Z

    .line 177
    const/4 v1, 0x0

    sput-boolean v1, Lcom/eta/carwake/CarWakeHook;->sCfgItemNavOn:Z

    .line 178
    sput-boolean v1, Lcom/eta/carwake/CarWakeHook;->sCfgItemHomeOn:Z

    .line 179
    sput-boolean v12, Lcom/eta/carwake/CarWakeHook;->sCfgItemPlayOn:Z

    .line 180
    sput-boolean v1, Lcom/eta/carwake/CarWakeHook;->sCfgKillOnDisconnect:Z

    .line 181
    new-instance v0, Ljava/util/ArrayList;

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "music"

    aput-object v3, v2, v1

    const-string v1, "home"

    aput-object v1, v2, v12

    const/4 v1, 0x2

    const-string v3, "play"

    aput-object v3, v2, v1

    .line 182
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/eta/carwake/CarWakeHook;->sCfgQueue:Ljava/util/List;

    .line 183
    sput v10, Lcom/eta/carwake/CarWakeHook;->sCfgItemGapSec:I

    .line 184
    sput-boolean v12, Lcom/eta/carwake/CarWakeHook;->sCfgPauseOnDisconnect:Z

    .line 185
    const-string v0, "CarWake: prefs=defaults (music only, gap=4s)"

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 186
    return-void
.end method

.method private static rememberMusicPkg(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 472
    if-eqz p1, :cond_3

    const-string v0, "com.miui.carlink"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "com.miui."

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 473
    const-string v0, "android"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 474
    :cond_0
    sget-object v0, Lcom/eta/carwake/CarWakeHook;->sLastMusicPkg:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 475
    :cond_1
    sput-object p1, Lcom/eta/carwake/CarWakeHook;->sLastMusicPkg:Ljava/lang/String;

    .line 476
    if-nez p0, :cond_2

    return-void

    .line 478
    :cond_2
    :try_start_0
    const-string v0, "carwake"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "last_music_pkg"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 481
    goto :goto_0

    .line 479
    :catchall_0
    move-exception p0

    .line 480
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "CarWake: rememberMusicPkg save failed: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 482
    :goto_0
    return-void

    .line 473
    :cond_3
    :goto_1
    return-void
.end method

.method private static declared-synchronized restoreOthers()V
    .locals 4

    const-class v0, Lcom/eta/carwake/CarWakeHook;

    monitor-enter v0

    .line 1363
    :try_start_0
    sget-object v1, Lcom/eta/carwake/CarWakeHook;->sPrevMuted:[Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    monitor-exit v0

    return-void

    .line 1364
    :cond_0
    const/4 v1, 0x0

    :try_start_1
    sput-object v1, Lcom/eta/carwake/CarWakeHook;->sPrevMuted:[Z

    .line 1365
    const/4 v1, 0x0

    sput-boolean v1, Lcom/eta/carwake/CarWakeHook;->sSilenceCarAudio:Z

    .line 1366
    invoke-static {}, Lcom/eta/carwake/CarWakeHook;->watchdog()Landroid/os/Handler;

    move-result-object v2

    .line 1367
    if-eqz v2, :cond_1

    sget-object v3, Lcom/eta/carwake/CarWakeHook;->MUTE_FORCE_RESTORE:Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1368
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "CarWake: listening ends, car audio restored (mutedMusic="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget v3, Lcom/eta/carwake/CarWakeHook;->sZeroMusic:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", ttsFrames="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget v3, Lcom/eta/carwake/CarWakeHook;->sSeenTts:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 1369
    sput v1, Lcom/eta/carwake/CarWakeHook;->sZeroMusic:I

    .line 1370
    sput v1, Lcom/eta/carwake/CarWakeHook;->sSeenTts:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1371
    monitor-exit v0

    return-void

    .line 1362
    :catchall_0
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method private static rootShell(Ljava/lang/String;)V
    .locals 4

    .line 740
    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "sh"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "-c"

    const/4 v3, 0x1

    aput-object v2, v1, v3

    const/4 v2, 0x2

    aput-object p0, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v0

    .line 741
    invoke-virtual {v0}, Ljava/lang/Process;->waitFor()I

    .line 742
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CarWake: root$ "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " (exit="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Process;->exitValue()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 745
    goto :goto_0

    .line 743
    :catchall_0
    move-exception v0

    .line 744
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CarWake: root$ failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " : "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 746
    :goto_0
    return-void
.end method

.method private static runStartupAction(Ljava/lang/ClassLoader;Landroid/content/Context;II)V
    .locals 12

    .line 884
    const-string v0, "CarWake: queue step "

    const/4 v1, 0x1

    :try_start_0
    sget-object v2, Lcom/eta/carwake/CarWakeHook;->sHomeCtx:Landroid/content/Context;

    if-eqz v2, :cond_0

    sget-object v2, Lcom/eta/carwake/CarWakeHook;->sHomeCtx:Landroid/content/Context;

    goto :goto_0

    :cond_0
    move-object v2, p1

    .line 885
    :goto_0
    if-nez p2, :cond_1

    .line 887
    invoke-static {p0}, Lcom/eta/carwake/CarWakeHook;->findOpenMediaUtil(Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 888
    const-string p1, "k"

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {p0, p1, v2}, Lde/robv/android/xposed/XposedHelpers;->callStaticMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 889
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    add-int/lit8 p1, p3, 0x1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ": opened music"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 890
    goto/16 :goto_6

    :cond_1
    const-string v2, "com.carwith.launcher.navigationrouting.NavigationRouting"

    const/4 v3, 0x5

    const/4 v4, 0x4

    const/4 v5, 0x3

    const-string v6, "getInstance"

    const/4 v7, 0x0

    if-ne p2, v1, :cond_4

    .line 892
    :try_start_1
    const-string p1, "com.carwith.launcher.map.MapConfigManager"

    invoke-static {p1, p0}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p1

    .line 894
    new-array v8, v7, [Ljava/lang/Object;

    invoke-static {p1, v6, v8}, Lde/robv/android/xposed/XposedHelpers;->callStaticMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 895
    const-string v8, "getCurrentMapPkg"

    new-array v9, v7, [Ljava/lang/Object;

    invoke-static {p1, v8, v9}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 896
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v8

    if-nez v8, :cond_2

    goto/16 :goto_1

    .line 904
    :cond_2
    const-string v8, "com.carwith.launcher.map.wms.MapNavigationParams"

    invoke-static {v8, p0}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v8

    .line 906
    const-string v9, "com.carwith.common.display.IDisplayStackManager$MyDisplayType"

    invoke-static {v9, p0}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v9

    .line 908
    const-string v10, "com.carwith.common.navigationrouting.INavigationRouting$NavigationFrom"

    invoke-static {v10, p0}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v10

    .line 912
    new-array v3, v3, [Ljava/lang/Class;

    const-class v11, Ljava/lang/String;

    aput-object v11, v3, v7

    aput-object v9, v3, v1

    const/4 v11, 0x2

    aput-object v10, v3, v11

    sget-object v11, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v11, v3, v5

    const-class v5, Landroid/view/View;

    aput-object v5, v3, v4

    invoke-virtual {v8, v3}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    .line 914
    invoke-virtual {v3, v1}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 915
    const-string v4, "BIG_MAP"

    .line 917
    invoke-static {v9, v4}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v4

    const-string v5, "FROM_DOCKER"

    .line 918
    invoke-static {v10, v5}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v5

    sget-object v8, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const/4 v9, 0x0

    filled-new-array {v9, v4, v5, v8, v9}, [Ljava/lang/Object;

    move-result-object v4

    .line 915
    invoke-virtual {v3, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 921
    invoke-static {v2, p0}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p0

    .line 923
    new-array v2, v7, [Ljava/lang/Object;

    invoke-static {p0, v6, v2}, Lde/robv/android/xposed/XposedHelpers;->callStaticMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 924
    const-string v2, "go"

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {p0, v2, v3}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 925
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    add-int/lit8 v2, p3, 0x1

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, ": opened nav dock-style (curMap="

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 927
    goto/16 :goto_6

    .line 897
    :cond_3
    :goto_1
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    add-int/lit8 p1, p3, 0x1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ": nav skipped (no map pkg)"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 898
    return-void

    .line 927
    :cond_4
    if-ne p2, v5, :cond_7

    .line 929
    sget-wide v2, Lcom/eta/carwake/CarWakeHook;->sLastPauseAtMs:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-lez v2, :cond_6

    .line 930
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sget-wide v4, Lcom/eta/carwake/CarWakeHook;->sLastPauseAtMs:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x1388

    cmp-long v2, v2, v4

    if-gez v2, :cond_6

    .line 932
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    add-int/lit8 v3, p3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": play delayed 3s (just disconnected)"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 933
    nop

    .line 934
    nop

    .line 935
    nop

    .line 936
    invoke-static {}, Lcom/eta/carwake/CarWakeHook;->watchdog()Landroid/os/Handler;

    move-result-object v2

    .line 937
    if-eqz v2, :cond_5

    .line 938
    new-instance v3, Lcom/eta/carwake/CarWakeHook$13;

    invoke-direct {v3, p1, p0, p3}, Lcom/eta/carwake/CarWakeHook$13;-><init>(Landroid/content/Context;Ljava/lang/ClassLoader;I)V

    const-wide/16 p0, 0xbb8

    invoke-virtual {v2, v3, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_2

    .line 946
    :cond_5
    invoke-static {p0, p1, p3}, Lcom/eta/carwake/CarWakeHook;->playMusicCard(Ljava/lang/ClassLoader;Landroid/content/Context;I)V

    .line 948
    :goto_2
    goto/16 :goto_6

    .line 949
    :cond_6
    invoke-static {p0, p1, p3}, Lcom/eta/carwake/CarWakeHook;->playMusicCard(Ljava/lang/ClassLoader;Landroid/content/Context;I)V

    goto/16 :goto_6

    .line 951
    :cond_7
    if-ne p2, v4, :cond_8

    .line 952
    invoke-static {p3, v1}, Lcom/eta/carwake/CarWakeHook;->skipMusicCard(IZ)V

    goto/16 :goto_6

    .line 953
    :cond_8
    if-ne p2, v3, :cond_9

    .line 954
    invoke-static {p3, v7}, Lcom/eta/carwake/CarWakeHook;->skipMusicCard(IZ)V

    goto/16 :goto_6

    .line 957
    :cond_9
    invoke-static {p3}, Lcom/eta/carwake/CarWakeHook;->clickDockHome(I)Z

    move-result p1

    if-eqz p1, :cond_a

    return-void

    .line 959
    :cond_a
    invoke-static {v2, p0}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p1

    .line 961
    new-array v2, v7, [Ljava/lang/Object;

    invoke-static {p1, v6, v2}, Lde/robv/android/xposed/XposedHelpers;->callStaticMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 962
    nop

    .line 964
    :try_start_2
    const-string v2, "goBack"

    new-array v3, v7, [Ljava/lang/Object;

    invoke-static {p1, v2, v3}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 965
    instance-of v3, v2, Ljava/lang/Boolean;

    if-eqz v3, :cond_b

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v2, :cond_b

    move v2, v1

    goto :goto_3

    :cond_b
    move v2, v7

    .line 968
    :goto_3
    goto :goto_4

    .line 966
    :catchall_0
    move-exception v2

    .line 967
    :try_start_3
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "CarWake: home: goBack failed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    move v2, v7

    .line 969
    :goto_4
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    add-int/lit8 v4, p3, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ": goBack="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 970
    if-nez v2, :cond_c

    .line 972
    :try_start_4
    const-string v2, "goBackAll"

    new-array v3, v7, [Ljava/lang/Object;

    invoke-static {p1, v2, v3}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 975
    goto :goto_5

    .line 973
    :catchall_1
    move-exception p1

    .line 974
    :try_start_5
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "CarWake: home: goBackAll failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 977
    :cond_c
    :goto_5
    invoke-static {p0, v7}, Lcom/eta/carwake/CarWakeHook;->ensureHomeFragment(Ljava/lang/ClassLoader;I)V

    .line 978
    invoke-static {}, Lcom/eta/carwake/CarWakeHook;->watchdog()Landroid/os/Handler;

    move-result-object p1

    .line 979
    if-eqz p1, :cond_d

    .line 980
    nop

    .line 981
    new-instance v2, Lcom/eta/carwake/CarWakeHook$14;

    invoke-direct {v2, p0}, Lcom/eta/carwake/CarWakeHook$14;-><init>(Ljava/lang/ClassLoader;)V

    const-wide/16 v3, 0x320

    invoke-virtual {p1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 991
    :cond_d
    :goto_6
    goto :goto_7

    .line 989
    :catchall_2
    move-exception p0

    .line 990
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    add-int/2addr p3, v1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " ("

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {p2}, Lcom/eta/carwake/CarWakeHook;->actionName(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ") failed: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 992
    :goto_7
    return-void
.end method

.method private static schedulePauseOnDisconnect(Landroid/content/Context;Landroid/os/Handler;)V
    .locals 6

    .line 1068
    :try_start_0
    invoke-static {}, Lcom/eta/carwake/CarWakeHook;->reloadPrefs()V

    .line 1069
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 1070
    sget-wide v2, Lcom/eta/carwake/CarWakeHook;->sLastPauseAtMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0xfa0

    cmp-long v2, v2, v4

    if-gez v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 1071
    :goto_0
    sget-boolean v3, Lcom/eta/carwake/CarWakeHook;->sCfgPauseOnDisconnect:Z

    if-eqz v3, :cond_1

    if-eqz v2, :cond_1

    .line 1072
    const-string v3, "CarWake: casting ended, pause debounced"

    invoke-static {v3}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 1074
    :cond_1
    sget-boolean v3, Lcom/eta/carwake/CarWakeHook;->sCfgPauseOnDisconnect:Z

    if-eqz v3, :cond_2

    if-nez v2, :cond_2

    .line 1075
    sput-wide v0, Lcom/eta/carwake/CarWakeHook;->sLastPauseAtMs:J

    .line 1076
    const-string v0, "CarWake: casting ended, pause music in 1200ms"

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 1078
    new-instance v0, Lcom/eta/carwake/CarWakeHook$15;

    invoke-direct {v0, p0}, Lcom/eta/carwake/CarWakeHook$15;-><init>(Landroid/content/Context;)V

    const-wide/16 v1, 0x4b0

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1090
    :cond_2
    sget-boolean v0, Lcom/eta/carwake/CarWakeHook;->sCfgKillOnDisconnect:Z

    if-eqz v0, :cond_3

    .line 1091
    new-instance v0, Lcom/eta/carwake/CarWakeHook$16;

    invoke-direct {v0, p0}, Lcom/eta/carwake/CarWakeHook$16;-><init>(Landroid/content/Context;)V

    const-wide/16 v1, 0x7d0

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_1

    .line 1098
    :cond_3
    const-string p0, "CarWake: casting ended, kill disabled"

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1102
    :goto_1
    goto :goto_2

    .line 1100
    :catchall_0
    move-exception p0

    .line 1101
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "CarWake: schedule pause failed: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 1103
    :goto_2
    return-void
.end method

.method private static scheduleStartupQueue(Ljava/lang/ClassLoader;Landroid/content/Context;Landroid/os/Handler;)V
    .locals 10

    .line 802
    invoke-static {}, Lcom/eta/carwake/CarWakeHook;->reloadPrefs()V

    .line 803
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 804
    sget-wide v2, Lcom/eta/carwake/CarWakeHook;->sLastAutoOpenMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x4e20

    cmp-long v2, v2, v4

    if-gez v2, :cond_0

    .line 805
    const-string p0, "CarWake: startup queue skipped (debounce)"

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 806
    return-void

    .line 808
    :cond_0
    sget-object v2, Lcom/eta/carwake/CarWakeHook;->sCfgQueueOn:Ljava/util/List;

    if-eqz v2, :cond_c

    sget-object v2, Lcom/eta/carwake/CarWakeHook;->sCfgQueueOn:Ljava/util/List;

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v2, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    goto/16 :goto_4

    .line 812
    :cond_1
    sput-wide v0, Lcom/eta/carwake/CarWakeHook;->sLastAutoOpenMs:J

    .line 815
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 816
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    sget-object v3, Lcom/eta/carwake/CarWakeHook;->sCfgQueue:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_a

    .line 817
    sget-object v3, Lcom/eta/carwake/CarWakeHook;->sCfgQueue:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 818
    sget-object v4, Lcom/eta/carwake/CarWakeHook;->sCfgQueueOn:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x1

    if-ge v2, v4, :cond_2

    sget-object v4, Lcom/eta/carwake/CarWakeHook;->sCfgQueueOn:Ljava/util/List;

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_2

    move v4, v5

    goto :goto_1

    :cond_2
    move v4, v1

    .line 819
    :goto_1
    if-nez v4, :cond_3

    goto :goto_2

    .line 820
    :cond_3
    const-string v4, "music"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 821
    :cond_4
    const-string v4, "nav"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 822
    :cond_5
    const-string v4, "home"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    const/4 v3, 0x2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 823
    :cond_6
    const-string v4, "play"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    const/4 v3, 0x3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 824
    :cond_7
    const-string v4, "prev"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8

    const/4 v3, 0x4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 825
    :cond_8
    const-string v4, "next"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9

    const/4 v3, 0x5

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 816
    :cond_9
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 828
    :cond_a
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    new-array v7, v2, [I

    .line 829
    move v2, v1

    :goto_3
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_b

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aput v3, v7, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 830
    :cond_b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CarWake: startup queue: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v7}, Lcom/eta/carwake/CarWakeHook;->describeQueue([I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", gap="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v2, Lcom/eta/carwake/CarWakeHook;->sCfgItemGapSec:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "s"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 833
    filled-new-array {v1}, [I

    move-result-object v4

    .line 834
    filled-new-array {v1}, [I

    move-result-object v5

    .line 835
    new-instance v0, Lcom/eta/carwake/CarWakeHook$12;

    move-object v3, v0

    move-object v6, p2

    move-object v8, p0

    move-object v9, p1

    invoke-direct/range {v3 .. v9}, Lcom/eta/carwake/CarWakeHook$12;-><init>([I[ILandroid/os/Handler;[ILjava/lang/ClassLoader;Landroid/content/Context;)V

    const-wide/16 p0, 0xbb8

    invoke-virtual {p2, v0, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 858
    return-void

    .line 809
    :cond_c
    :goto_4
    const-string p0, "CarWake: no startup item enabled, skip"

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 810
    return-void
.end method

.method private static sendMediaButtonToApp(Landroid/content/Context;Ljava/lang/String;)V
    .locals 5

    .line 719
    const-string v0, "android.intent.extra.KEY_EVENT"

    const-string v1, "android.intent.action.MEDIA_BUTTON"

    :try_start_0
    new-instance v2, Landroid/view/KeyEvent;

    const/4 v3, 0x0

    const/16 v4, 0x7e

    invoke-direct {v2, v3, v4}, Landroid/view/KeyEvent;-><init>(II)V

    .line 721
    new-instance v3, Landroid/content/Intent;

    invoke-direct {v3, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 722
    invoke-virtual {v3, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 723
    invoke-virtual {v3, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 724
    invoke-virtual {p0, v3}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 725
    const/4 v3, 0x1

    invoke-static {v2, v3}, Landroid/view/KeyEvent;->changeAction(Landroid/view/KeyEvent;I)Landroid/view/KeyEvent;

    move-result-object v2

    .line 727
    new-instance v3, Landroid/content/Intent;

    invoke-direct {v3, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 728
    invoke-virtual {v3, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 729
    invoke-virtual {v3, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 730
    invoke-virtual {p0, v3}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 731
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "CarWake: MEDIA_BUTTON broadcast -> "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 734
    goto :goto_0

    .line 732
    :catchall_0
    move-exception p0

    .line 733
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "CarWake: media button broadcast failed: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 735
    :goto_0
    return-void
.end method

.method private static sessionState(Landroid/content/Context;Ljava/lang/String;)I
    .locals 3

    .line 611
    const/4 v0, -0x1

    if-nez p1, :cond_0

    return v0

    .line 613
    :cond_0
    :try_start_0
    const-string v1, "media_session"

    .line 615
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/session/MediaSessionManager;

    .line 617
    const/4 v1, 0x0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p0, v1}, Landroid/media/session/MediaSessionManager;->getActiveSessions(Landroid/content/ComponentName;)Ljava/util/List;

    move-result-object v1

    .line 618
    :goto_0
    if-nez v1, :cond_2

    return v0

    .line 619
    :cond_2
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_3
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/session/MediaController;

    .line 620
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    goto :goto_1

    .line 621
    :cond_4
    invoke-virtual {v1}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object p0

    .line 622
    if-nez p0, :cond_5

    goto :goto_2

    :cond_5
    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getState()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_2
    return v0

    .line 626
    :cond_6
    goto :goto_3

    .line 624
    :catchall_0
    move-exception p0

    .line 625
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CarWake: sessionState failed: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 627
    :goto_3
    return v0
.end method

.method private static skipMusicCard(IZ)V
    .locals 7

    .line 776
    nop

    .line 777
    invoke-static {}, Lcom/eta/carwake/CarWakeHook;->pickMusicCard()Ljava/lang/Object;

    move-result-object v0

    .line 778
    if-eqz v0, :cond_0

    invoke-static {v0}, Lcom/eta/carwake/CarWakeHook;->musicControllerOf(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 779
    :goto_0
    const-string v2, ": "

    const-string v3, "CarWake: queue step "

    if-nez v1, :cond_2

    .line 780
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    add-int/lit8 p0, p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    if-eqz p1, :cond_1

    const-string p1, "prev"

    goto :goto_1

    :cond_1
    const-string p1, "next"

    :goto_1
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " skipped (no media session)"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 782
    return-void

    .line 785
    :cond_2
    :try_start_0
    const-string v4, "B"

    const/4 v5, 0x0

    new-array v6, v5, [Ljava/lang/Object;

    invoke-static {v1, v4, v6}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 786
    if-eqz v1, :cond_6

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_3

    goto :goto_4

    .line 790
    :cond_3
    const-string v4, "ma.a"

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-static {v4, v0}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    .line 791
    const-string v4, "p"

    new-array v5, v5, [Ljava/lang/Object;

    invoke-static {v0, v4, v5}, Lde/robv/android/xposed/XposedHelpers;->callStaticMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 792
    if-eqz p1, :cond_4

    const-string v4, "K"

    goto :goto_2

    :cond_4
    const-string v4, "J"

    :goto_2
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v0, v4, v5}, Lde/robv/android/xposed/XposedHelpers;->callMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 793
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    add-int/lit8 v4, p0, 0x1

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 794
    if-eqz p1, :cond_5

    const-string p1, "skip to previous"

    goto :goto_3

    :cond_5
    const-string p1, "skip to next"

    :goto_3
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " ("

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ")"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 793
    invoke-static {p1}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 797
    goto :goto_5

    .line 787
    :cond_6
    :goto_4
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    add-int/lit8 v0, p0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ": skip skipped (no pkg)"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 788
    return-void

    .line 795
    :catchall_0
    move-exception p1

    .line 796
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    add-int/lit8 p0, p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ": skip failed: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 798
    :goto_5
    return-void
.end method

.method private static startMusicService(Landroid/content/Context;Ljava/lang/String;)V
    .locals 8

    .line 674
    const/4 v0, 0x1

    new-array v1, v0, [Landroid/content/ServiceConnection;

    .line 675
    new-instance v2, Lcom/eta/carwake/CarWakeHook$11;

    invoke-direct {v2, p0}, Lcom/eta/carwake/CarWakeHook$11;-><init>(Landroid/content/Context;)V

    .line 690
    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 692
    :try_start_0
    new-instance v1, Landroid/content/Intent;

    const-string v4, "android.media.browse.MediaBrowserService"

    invoke-direct {v1, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 693
    invoke-virtual {v1, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    .line 694
    nop

    .line 695
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    invoke-virtual {v4, v1, v3}, Landroid/content/pm/PackageManager;->queryIntentServices(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v3

    .line 696
    if-eqz v3, :cond_2

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_1

    .line 700
    :cond_0
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/pm/ResolveInfo;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 702
    :try_start_1
    new-instance v5, Landroid/content/Intent;

    invoke-direct {v5, v1}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    new-instance v6, Landroid/content/ComponentName;

    iget-object v7, v4, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    iget-object v7, v7, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    invoke-direct {v6, p1, v7}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 703
    invoke-virtual {v5, v6}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v5

    .line 704
    invoke-virtual {p0, v5, v2, v0}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    .line 705
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "CarWake: startMusicService bound "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v4, v4, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    iget-object v4, v4, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 706
    return-void

    .line 707
    :catchall_0
    move-exception v4

    .line 708
    :try_start_2
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "CarWake: startMusicService bind failed: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 710
    goto :goto_0

    .line 713
    :cond_1
    goto :goto_2

    .line 697
    :cond_2
    :goto_1
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "CarWake: startMusicService: no MBS in "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 698
    return-void

    .line 711
    :catchall_1
    move-exception p0

    .line 712
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "CarWake: startMusicService failed: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 714
    :goto_2
    return-void
.end method

.method private static watchdog()Landroid/os/Handler;
    .locals 2

    .line 1283
    sget-object v0, Lcom/eta/carwake/CarWakeHook;->sMuteWatchdog:Landroid/os/Handler;

    .line 1284
    if-nez v0, :cond_0

    .line 1285
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    .line 1286
    if-eqz v1, :cond_0

    .line 1287
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 1288
    sput-object v0, Lcom/eta/carwake/CarWakeHook;->sMuteWatchdog:Landroid/os/Handler;

    .line 1291
    :cond_0
    return-object v0
.end method


# virtual methods
.method public handleLoadPackage(Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;)V
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    :try_start_qm
    iget-object v12, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->packageName:Ljava/lang/String;

    const-string v13, "com.tencent.qqmusic"

    invoke-virtual {v13, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v12

    if-eqz v12, :cond_qm

    iget-object v12, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->classLoader:Ljava/lang/ClassLoader;

    :cond_qm
    :try_end_qm
    .catchall {:try_start_qm .. :try_end_qm} :catch_qm

    goto :goto_qm

    :catch_qm
    move-exception v12

    :goto_qm
    .line 1375
    const-string v0, "getInt"

    const-string v1, "android.provider.Settings$Global"

    iget-object v2, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->packageName:Ljava/lang/String;

    .line 1378
    invoke-static {}, Lcom/eta/carwake/CarWakeHook;->reloadPrefs()V

    .line 1381
    nop

    .line 1382
    sget-object v3, Lcom/eta/carwake/CarWakeHook;->BLIND_PKGS:[Ljava/lang/String;

    array-length v4, v3

    const/4 v5, 0x0

    move v6, v5

    :goto_0
    const/4 v7, 0x1

    if-ge v6, v4, :cond_1

    aget-object v8, v3, v6

    .line 1383
    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_0

    move v3, v7

    goto :goto_1

    .line 1382
    :cond_0
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_1
    move v3, v5

    .line 1385
    :goto_1
    if-eqz v3, :cond_2

    .line 1386
    new-instance v3, Lcom/eta/carwake/CarWakeHook$19;

    invoke-direct {v3, p0, v2}, Lcom/eta/carwake/CarWakeHook$19;-><init>(Lcom/eta/carwake/CarWakeHook;Ljava/lang/String;)V

    .line 1401
    :try_start_0
    iget-object v4, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->classLoader:Ljava/lang/ClassLoader;

    const-class v6, Landroid/content/ContentResolver;

    const-class v8, Ljava/lang/String;

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v6, v8, v9, v3}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v1, v4, v0, v6}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 1403
    iget-object v4, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->classLoader:Ljava/lang/ClassLoader;

    const-class v6, Landroid/content/ContentResolver;

    const-class v8, Ljava/lang/String;

    filled-new-array {v6, v8, v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v1, v4, v0, v3}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1407
    goto :goto_2

    .line 1405
    :catchall_0
    move-exception v0

    .line 1406
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "CarWake: blind hook failed in "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " : "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 1411
    :cond_2
    :goto_2
    const-string v0, "com.miui.voicetrigger"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "android.app.ContextImpl"

    if-eqz v0, :cond_3

    .line 1412
    new-instance v0, Lcom/eta/carwake/CarWakeHook$20;

    invoke-direct {v0, p0}, Lcom/eta/carwake/CarWakeHook$20;-><init>(Lcom/eta/carwake/CarWakeHook;)V

    .line 1448
    :try_start_1
    iget-object p1, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->classLoader:Ljava/lang/ClassLoader;

    const-string v3, "startForegroundService"

    const-class v4, Landroid/content/Intent;

    filled-new-array {v4, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, p1, v3, v0}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 1450
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "CarWake: redirect hook installed in "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1453
    goto :goto_3

    .line 1451
    :catchall_1
    move-exception p1

    .line 1452
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CarWake: redirect hook failed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 1454
    :goto_3
    return-void

    .line 1458
    :cond_3
    const-string v0, "com.miui.carlink"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 1459
    nop

    .line 1461
    :try_start_2
    const-string v0, "com.xiaomi.ai.i"

    iget-object v3, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->classLoader:Ljava/lang/ClassLoader;

    invoke-static {v0, v3}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_9

    .line 1465
    nop

    .line 1468
    new-instance v3, Lcom/eta/carwake/CarWakeHook$21;

    invoke-direct {v3, p0}, Lcom/eta/carwake/CarWakeHook$21;-><init>(Lcom/eta/carwake/CarWakeHook;)V

    .line 1475
    :try_start_3
    const-string v4, "T0"

    invoke-static {v0, v4, v3}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 1476
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "CarWake: asr-start mute hook installed in "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 1479
    goto :goto_4

    .line 1477
    :catchall_2
    move-exception v3

    .line 1478
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "CarWake: asr-start mute hook failed: "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 1482
    :goto_4
    new-instance v3, Lcom/eta/carwake/CarWakeHook$22;

    invoke-direct {v3, p0}, Lcom/eta/carwake/CarWakeHook$22;-><init>(Lcom/eta/carwake/CarWakeHook;)V

    .line 1488
    const/4 v4, 0x3

    new-array v6, v4, [Ljava/lang/String;

    const-string v8, "U0"

    aput-object v8, v6, v5

    const-string v8, "V"

    aput-object v8, v6, v7

    const/4 v7, 0x2

    const-string v9, "c0"

    aput-object v9, v6, v7

    :goto_5
    if-ge v5, v4, :cond_4

    aget-object v7, v6, v5

    .line 1490
    :try_start_4
    invoke-static {v0, v7, v3}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 1493
    goto :goto_6

    .line 1491
    :catchall_3
    move-exception v9

    .line 1492
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "CarWake: asr-stop hook "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v10, " failed: "

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 1488
    :goto_6
    add-int/lit8 v5, v5, 0x1

    goto :goto_5

    .line 1499
    :cond_4
    :try_start_5
    const-string v3, "net.easyconn.carman.sdk_communication.EcSdkManager"

    iget-object v4, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->classLoader:Ljava/lang/ClassLoader;

    invoke-static {v3, v4}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    .line 1501
    new-instance v4, Lcom/eta/carwake/CarWakeHook$23;

    invoke-direct {v4, p0}, Lcom/eta/carwake/CarWakeHook$23;-><init>(Lcom/eta/carwake/CarWakeHook;)V

    .line 1526
    const-string v5, "processAudio"

    invoke-static {v3, v5, v4}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 1527
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "CarWake: easyconn car-audio silence hook installed in "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 1530
    goto :goto_7

    .line 1528
    :catchall_4
    move-exception v3

    .line 1529
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "CarWake: easyconn silence hook failed: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 1534
    :goto_7
    :try_start_6
    const-string v3, "m1.b$f"

    iget-object v4, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->classLoader:Ljava/lang/ClassLoader;

    invoke-static {v3, v4}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3

    .line 1535
    new-instance v4, Lcom/eta/carwake/CarWakeHook$24;

    invoke-direct {v4, p0}, Lcom/eta/carwake/CarWakeHook$24;-><init>(Lcom/eta/carwake/CarWakeHook;)V

    .line 1549
    const-string v5, "a"

    invoke-static {v3, v5, v4}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 1550
    const-string v5, "b"

    invoke-static {v3, v5, v4}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 1551
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "CarWake: car-audio silence hooks installed in "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    .line 1554
    goto :goto_8

    .line 1552
    :catchall_5
    move-exception v3

    .line 1553
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "CarWake: car-audio silence hooks failed: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 1557
    :goto_8
    new-instance v3, Lcom/eta/carwake/CarWakeHook$25;

    invoke-direct {v3, p0}, Lcom/eta/carwake/CarWakeHook$25;-><init>(Lcom/eta/carwake/CarWakeHook;)V

    .line 1596
    :try_start_7
    invoke-static {v0, v8, v3}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;

    .line 1597
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "CarWake: asr-timeout retry hook installed in "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    .line 1600
    goto :goto_9

    .line 1598
    :catchall_6
    move-exception v0

    .line 1599
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "CarWake: asr-timeout retry hook failed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 1610
    :goto_9
    :try_start_8
    iget-object v0, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->classLoader:Ljava/lang/ClassLoader;

    invoke-static {v0}, Lcom/eta/carwake/CarWakeHook;->installAutoOpenMusic(Ljava/lang/ClassLoader;)V

    .line 1611
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "CarWake: auto-open music on cast-connect installed in "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_7

    .line 1614
    goto :goto_a

    .line 1612
    :catchall_7
    move-exception v0

    .line 1613
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "CarWake: auto-open music install failed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 1618
    :goto_a
    :try_start_9
    new-instance v0, Lcom/eta/carwake/CarWakeHook$26;

    invoke-direct {v0, p0}, Lcom/eta/carwake/CarWakeHook$26;-><init>(Lcom/eta/carwake/CarWakeHook;)V

    .line 1675
    iget-object p1, p1, Lde/robv/android/xposed/callbacks/XC_LoadPackage$LoadPackageParam;->classLoader:Ljava/lang/ClassLoader;

    const-string v3, "startService"

    const-class v4, Landroid/content/Intent;

    filled-new-array {v4, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, p1, v3, v0}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 1677
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "CarWake: continuation takeover hook installed in "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_8

    .line 1680
    goto :goto_b

    .line 1678
    :catchall_8
    move-exception p1

    .line 1679
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CarWake: continuation takeover hook failed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    goto :goto_b

    .line 1462
    :catchall_9
    move-exception p1

    .line 1463
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CarWake: engine class not found: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    .line 1464
    return-void

    .line 1682
    :cond_5
    :goto_b
    return-void
.end method

# --- CarWake v1.66: CarWith 4.0.25+ voice bridge (VoiceService 已 exported=false) ---

.method public static requestCarVoice(Landroid/content/Context;)Z
    .locals 5

    :try_start_0
    invoke-static {}, Lcom/eta/carwake/CarWakeHook;->buildDockerIntent()Landroid/content/Intent;
    move-result-object v0
    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v1, :cond_1
    const-string v0, "CarWake: voice wake redirected directly to CarWith voice"
    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    const/4 v0, 0x1
    return v0

    :catch_0
    move-exception v1

    :cond_1
    :try_start_1
    new-instance v0, Landroid/content/Intent;
    const-string v1, "com.eta.carwake.WAKE_CAR_VOICE"
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const-string v1, "com.miui.carlink"
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;
    invoke-virtual {p0, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catch_1

    const-string v0, "CarWake: voice wake sent to carlink via bridge broadcast"
    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    const/4 v0, 0x1
    return v0

    :catch_1
    move-exception v0
    const-string v1, "CarWake: voice bridge broadcast failed"
    invoke-static {v1}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    const/4 v0, 0x0
    return v0
.end method


.method public static installVoiceBridge(Landroid/content/Context;)V
    .locals 4

    :try_start_0
    new-instance v0, Landroid/content/IntentFilter;
    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V
    const-string v1, "com.eta.carwake.WAKE_CAR_VOICE"
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
    new-instance v1, Lcom/eta/carwake/CarVoiceReceiver;
    invoke-direct {v1}, Lcom/eta/carwake/CarVoiceReceiver;-><init>()V
    const/4 v2, 0x2
    invoke-virtual {p0, v1, v0, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catch_0

    const-string v0, "CarWake: voice bridge receiver registered (exported)"
    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    return-void

    :catch_0
    move-exception v0

    :try_start_1
    new-instance v2, Landroid/content/IntentFilter;
    invoke-direct {v2}, Landroid/content/IntentFilter;-><init>()V
    const-string v3, "com.eta.carwake.WAKE_CAR_VOICE"
    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V
    new-instance v3, Lcom/eta/carwake/CarVoiceReceiver;
    invoke-direct {v3}, Lcom/eta/carwake/CarVoiceReceiver;-><init>()V
    invoke-virtual {p0, v3, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catch_1

    const-string v0, "CarWake: voice bridge receiver registered (legacy)"
    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    return-void

    :catch_1
    move-exception v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "CarWake: voice bridge register failed: "
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    return-void
.end method


.method public static requestCarVoiceDirect(Landroid/content/Context;)V
    .locals 3

    :try_start_0
    invoke-static {}, Lcom/eta/carwake/CarWakeHook;->buildDockerIntent()Landroid/content/Intent;
    move-result-object v0
    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catch_0

    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "CarWake: carlink voice started in-process, cn="
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    return-void

    :catch_0
    move-exception v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "CarWake: carlink voice start failed: "
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    return-void
.end method


.method public static installCoverHook(Ljava/lang/ClassLoader;)V
    .locals 4

    :try_start_0
    const-string v0, "ab.c"
    invoke-static {v0, p0}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;
    move-result-object v0

    new-instance v1, Lcom/eta/carwake/CarWakeHook$27;
    invoke-direct {v1}, Lcom/eta/carwake/CarWakeHook$27;-><init>()V

    const-string v2, "d"
    invoke-static {v0, v2, v1}, Lde/robv/android/xposed/XposedBridge;->hookAllMethods(Ljava/lang/Class;Ljava/lang/String;Lde/robv/android/xposed/XC_MethodHook;)Ljava/util/Set;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catch_0

    const-string v0, "CarWake: cover uri hook installed (ab.c.d all overloads)"
    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    return-void

    :catch_0
    move-exception v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "CarWake: cover uri hook failed: "
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    return-void
.end method


.method public static installCoverHook2(Ljava/lang/ClassLoader;)V
    .locals 4

    :try_start_0
    const-string v0, "sa.a"
    const-string v1, "b"
    new-instance v2, Lcom/eta/carwake/CarWakeHook$28;
    invoke-direct {v2}, Lcom/eta/carwake/CarWakeHook$28;-><init>()V
    filled-new-array {v2}, [Ljava/lang/Object;
    move-result-object v3
    invoke-static {v0, p0, v1, v3}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catch_0

    const-string v0, "CarWake: cover loader hook installed (sa.a.b)"
    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    return-void

    :catch_0
    move-exception v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "CarWake: cover loader hook failed: "
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    return-void
.end method


.method public static installGlideTrace(Ljava/lang/ClassLoader;)V
    .locals 5

    :try_start_0
    const-string v0, "com.bumptech.glide.f"
    const-string v1, "M0"
    const-string v2, "android.net.Uri"
    invoke-static {v2, p0}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;
    move-result-object v2
    new-instance v3, Lcom/eta/carwake/CarWakeHook$29;
    invoke-direct {v3}, Lcom/eta/carwake/CarWakeHook$29;-><init>()V
    filled-new-array {v2, v3}, [Ljava/lang/Object;
    move-result-object v4
    invoke-static {v0, p0, v1, v4}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catch_0

    const-string v0, "CarWake: glide trace hook installed (f.M0)"
    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    return-void

    :catch_0
    move-exception v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "CarWake: glide trace hook failed: "
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    return-void
.end method


.method public static installCoverFix(Ljava/lang/ClassLoader;)V
    .locals 5

    :try_start_0
    const-string v0, "android.net.Uri"
    invoke-static {v0, p0}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;
    move-result-object v2

    const-string v0, "android.graphics.Bitmap"
    invoke-static {v0, p0}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;
    move-result-object v3

    new-instance v4, Lcom/eta/carwake/CarWakeHook$30;
    invoke-direct {v4}, Lcom/eta/carwake/CarWakeHook$30;-><init>()V

    filled-new-array {v2, v3, v3, v4}, [Ljava/lang/Object;
    move-result-object v4

    const-string v0, "com.carwith.launcher.card.v2.widget.MusicViewA"
    const-string v1, "D"
    invoke-static {v0, p0, v1, v4}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catch_0

    const-string v0, "CarWake: cover fix via MusicViewA.D"
    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    return-void

    :catch_0
    move-exception v0

    :try_start_1
    const-string v0, "android.net.Uri"
    invoke-static {v0, p0}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;
    move-result-object v2

    new-instance v3, Lcom/eta/carwake/CarWakeHook$39;
    invoke-direct {v3}, Lcom/eta/carwake/CarWakeHook$39;-><init>()V

    filled-new-array {v2, v3}, [Ljava/lang/Object;
    move-result-object v4

    const-string v0, "com.bumptech.glide.g"
    const-string v1, "r"
    invoke-static {v0, p0, v1, v4}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catch_1

    const-string v0, "CarWake: cover fix via glide fallback"
    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    return-void

    :catch_1
    move-exception v0
    const-string v0, "CarWake: cover fix failed on both hooks"
    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    return-void
.end method


.method public static installSonifyProbe(Ljava/lang/ClassLoader;)V
    .locals 4

    :try_start_0
    const-string v0, "yos.music.player.data.libraries.YosMediaItem"
    const-string v1, "getThumb"
    new-instance v2, Lcom/eta/carwake/CarWakeHook$31;
    invoke-direct {v2}, Lcom/eta/carwake/CarWakeHook$31;-><init>()V
    filled-new-array {v2}, [Ljava/lang/Object;
    move-result-object v3
    invoke-static {v0, p0, v1, v3}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catch_0

    const-string v0, "CarWake: sonify thumb probe installed"
    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    return-void

    :catch_0
    move-exception v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "CarWake: sonify thumb probe failed: "
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    return-void
.end method


.method public static installSonifyProbe2(Ljava/lang/ClassLoader;)V
    .locals 7

    :try_start_0
    const-string v0, "d24"
    invoke-static {v0, p0}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;
    move-result-object v0

    const-string v1, "java.lang.String"
    invoke-static {v1, p0}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;
    move-result-object v1

    const-string v2, "android.net.Uri"
    invoke-static {v2, p0}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;
    move-result-object v2

    sget-object v3, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const-string v4, "android.graphics.Bitmap"
    invoke-static {v4, p0}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;
    move-result-object v4

    new-instance v5, Lcom/eta/carwake/CarWakeHook$32;
    invoke-direct {v5}, Lcom/eta/carwake/CarWakeHook$32;-><init>()V

    filled-new-array/range {v0 .. v5}, [Ljava/lang/Object;
    move-result-object v6

    const-string v0, "h33"
    const-string v1, "l"
    invoke-static {v0, p0, v1, v6}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catch_0

    const-string v0, "CarWake: sonify publish probe installed"
    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    return-void

    :catch_0
    move-exception v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "CarWake: sonify publish probe failed: "
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    return-void
.end method


.method public static installSonifyProbe3(Ljava/lang/ClassLoader;)V
    .locals 4

    :try_start_0
    const-string v0, "zn1"
    const-string v1, "getMediaMetadata"
    new-instance v2, Lcom/eta/carwake/CarWakeHook$33;
    invoke-direct {v2}, Lcom/eta/carwake/CarWakeHook$33;-><init>()V
    filled-new-array {v2}, [Ljava/lang/Object;
    move-result-object v3
    invoke-static {v0, p0, v1, v3}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catch_0

    const-string v0, "CarWake: sonify player probe installed"
    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    return-void

    :catch_0
    move-exception v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "CarWake: sonify player probe failed: "
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    return-void
.end method


.method public static installSonifyProbe4(Ljava/lang/ClassLoader;)V
    .locals 5

    :try_start_0
    const-string v0, "yos.music.player.data.libraries.YosMediaItem"
    invoke-static {v0, p0}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;
    move-result-object v0

    const-string v1, "yos.music.player.data.libraries.MusicLibrary"
    const-string v2, "toMediaItem"
    new-instance v3, Lcom/eta/carwake/CarWakeHook$34;
    invoke-direct {v3}, Lcom/eta/carwake/CarWakeHook$34;-><init>()V
    filled-new-array {v0, v3}, [Ljava/lang/Object;
    move-result-object v4

    invoke-static {v1, p0, v2, v4}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catch_0

    const-string v0, "CarWake: toMediaItem probe installed"
    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    return-void

    :catch_0
    move-exception v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "CarWake: toMediaItem probe failed: "
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    return-void
.end method


.method public static installSonifyProbe5(Ljava/lang/ClassLoader;)V
    .locals 4

    :try_start_0
    const-string v0, "zn1"
    const-string v1, "R0"
    new-instance v2, Lcom/eta/carwake/CarWakeHook$35;
    invoke-direct {v2}, Lcom/eta/carwake/CarWakeHook$35;-><init>()V
    filled-new-array {v2}, [Ljava/lang/Object;
    move-result-object v3
    invoke-static {v0, p0, v1, v3}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catch_0

    const-string v0, "CarWake: R0 probe installed"
    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    return-void

    :catch_0
    move-exception v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "CarWake: R0 probe failed: "
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    return-void
.end method


.method public static resolveArtwork()Landroid/net/Uri;
    .locals 8

    :try_start_0
    sget-object v0, Lcom/eta/carwake/CarWakeHook;->sAppCtx:Landroid/content/Context;

    if-nez v0, :cond_0
    const/4 v0, 0x0
    return-object v0

    :cond_0
    const-string v1, "media_session"
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/media/session/MediaSessionManager;

    if-nez v0, :cond_1
    const/4 v0, 0x0
    return-object v0

    :cond_1
    new-instance v1, Landroid/content/ComponentName;
    const-string v2, "com.miui.carlink"
    const-string v3, "com.miui.carlink.castfwk.notify.CarNotificationListenerService"
    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/media/session/MediaSessionManager;->getActiveSessions(Landroid/content/ComponentName;)Ljava/util/List;
    move-result-object v0

    if-nez v0, :cond_2
    const/4 v0, 0x0
    return-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-nez v2, :cond_3
    const/4 v0, 0x0
    return-object v0

    :cond_3
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroid/media/session/MediaController;

    invoke-virtual {v2}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;
    move-result-object v3
    const-string v4, "com.tencent.qqmusic"
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :cond_4
    goto :goto_0

    :cond_4
    invoke-virtual {v2}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;
    move-result-object v2
    if-nez v2, :cond_5
    goto :goto_0

    :cond_5
    const-string v3, "android.media.metadata.DISPLAY_ICON_URI"
    invoke-virtual {v2, v3}, Landroid/media/MediaMetadata;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    if-nez v2, :cond_6
    goto :goto_0

    :cond_6
    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v2
    return-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0
    const/4 v0, 0x0
    return-object v0
.end method


.method public static installCoverClick(Ljava/lang/ClassLoader;)V
    .locals 5

    :try_start_9
    const-string v0, "android.view.View"
    invoke-static {v0, p0}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;
    move-result-object v2

    new-instance v3, Lcom/eta/carwake/CarWakeHook$36;
    invoke-direct {v3, p0}, Lcom/eta/carwake/CarWakeHook$36;-><init>(Ljava/lang/ClassLoader;)V

    filled-new-array {v2, v3}, [Ljava/lang/Object;
    move-result-object v4

    const-string v0, "com.carwith.launcher.card.v2.widget.MusicViewA"
    const-string v1, "onClick"
    invoke-static {v0, p0, v1, v4}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catch_9

    :catch_9
    :try_start_1
    const-string v0, "java.lang.String"
    invoke-static {v0, p0}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;
    move-result-object v2

    new-instance v3, Lcom/eta/carwake/CarWakeHook$37;
    invoke-direct {v3}, Lcom/eta/carwake/CarWakeHook$37;-><init>()V

    filled-new-array {v2, v3}, [Ljava/lang/Object;
    move-result-object v4

    const-string v0, "com.carwith.launcher.card.v2.widget.MusicViewA"
    const-string v1, "e0"
    invoke-static {v0, p0, v1, v4}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catch_1

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    new-instance v3, Lcom/eta/carwake/CarWakeHook$45;
    invoke-direct {v3}, Lcom/eta/carwake/CarWakeHook$45;-><init>()V

    filled-new-array {v2, v3}, [Ljava/lang/Object;
    move-result-object v4

    :try_start_5
    const-string v0, "com.carwith.launcher.card.v2.widget.MusicViewA"
    const-string v1, "H0"
    invoke-static {v0, p0, v1, v4}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catch_5

    :catch_5
    const-string v0, "CarWake: lyric whitelist installed"
    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    return-void    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    return-void

    :catch_2
    move-exception v0
    const-string v0, "CarWake: lyric whitelist installed (V hook failed)"
    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    return-void

    :catch_1
    move-exception v0
    const-string v0, "CarWake: lyric whitelist hook failed"
    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    return-void
.end method


.method public static installCoverInit(Ljava/lang/ClassLoader;)V
    .locals 4

    :try_start_0
    new-instance v2, Lcom/eta/carwake/CarWakeHook$38;
    invoke-direct {v2}, Lcom/eta/carwake/CarWakeHook$38;-><init>()V

    filled-new-array {v2}, [Ljava/lang/Object;
    move-result-object v3

    const-string v0, "com.carwith.launcher.card.v2.widget.MusicViewA"
    const-string v1, "onAttachedToWindow"
    invoke-static {v0, p0, v1, v3}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catch_0

    const-string v0, "CarWake: card layout sync hook installed"
    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    return-void

    :catch_0
    move-exception v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "CarWake: card layout sync hook failed: "
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    return-void
.end method


.method public static installLyricFix(Ljava/lang/ClassLoader;)V
    .locals 5

    :try_start_0
    const-string v0, "android.support.v4.media.MediaMetadataCompat"
    invoke-static {v0, p0}, Lde/robv/android/xposed/XposedHelpers;->findClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;
    move-result-object v2

    new-instance v3, Lcom/eta/carwake/CarWakeHook$44;
    invoke-direct {v3}, Lcom/eta/carwake/CarWakeHook$44;-><init>()V

    filled-new-array {v2, v3}, [Ljava/lang/Object;
    move-result-object v4

    const-string v0, "pa.c"
    const-string v1, "B"
    invoke-static {v0, p0, v1, v4}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catch_0

    const-string v0, "CarWake: lyric CR fix installed"
    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    return-void

    :catch_0
    move-exception v0
    const-string v0, "CarWake: lyric CR fix failed"
    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V
    return-void
.end method

.method public static installLyricColorFix(Ljava/lang/ClassLoader;)V
    .locals 4

    :try_start_0
    new-instance v0, Lcom/eta/carwake/CarWakeHook$46;
    invoke-direct {v0, p0}, Lcom/eta/carwake/CarWakeHook$46;-><init>(Ljava/lang/ClassLoader;)V

    filled-new-array {v0}, [Ljava/lang/Object;
    move-result-object v1

    const-string v2, "com.carwith.launcher.media.lyric.MinLrcView"
    const-string v3, "D"

    invoke-static {v2, p0, v3, v1}, Lde/robv/android/xposed/XposedHelpers;->findAndHookMethod(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/String;[Ljava/lang/Object;)Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catch_0

    const-string v0, "CarWake: lyric day color fix installed"
    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    return-void

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "CarWake: lyric day color fix failed: "
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static {v0}, Lde/robv/android/xposed/XposedBridge;->log(Ljava/lang/String;)V

    return-void
.end method
