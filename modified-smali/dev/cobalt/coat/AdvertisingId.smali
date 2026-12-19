.class public Ldev/cobalt/coat/AdvertisingId;
.super Ljava/lang/Object;
.source "AdvertisingId.java"


# instance fields
.field private volatile mAdvertisingIdInfo:Lcom/google/android/gms/ads/identifier/AdvertisingIdClient$Info;

.field private final mAdvertisingIdInfoLock:Ljava/lang/Object;

.field private final mContext:Landroid/content/Context;

.field private final mSingleThreadExecutor:Ljava/util/concurrent/ExecutorService;


# direct methods
.method public static synthetic $r8$lambda$2lODOKEk5mfbGZTsaOquh17WtrM(Ldev/cobalt/coat/AdvertisingId;)V
    .locals 0

    invoke-direct {p0}, Ldev/cobalt/coat/AdvertisingId;->lambda$refresh$0()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "context"
        }
    .end annotation

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Ldev/cobalt/coat/AdvertisingId;->mAdvertisingIdInfoLock:Ljava/lang/Object;

    .line 41
    iput-object p1, p0, Ldev/cobalt/coat/AdvertisingId;->mContext:Landroid/content/Context;

    .line 42
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Ldev/cobalt/coat/AdvertisingId;->mSingleThreadExecutor:Ljava/util/concurrent/ExecutorService;

    .line 43
    const/4 v0, 0x0

    iput-object v0, p0, Ldev/cobalt/coat/AdvertisingId;->mAdvertisingIdInfo:Lcom/google/android/gms/ads/identifier/AdvertisingIdClient$Info;

    .line 44
    invoke-virtual {p0}, Ldev/cobalt/coat/AdvertisingId;->refresh()V

    .line 45
    return-void
.end method

.method private synthetic lambda$refresh$0()V
    .locals 5

    .line 56
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Ldev/cobalt/coat/AdvertisingId;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/google/android/gms/ads/identifier/AdvertisingIdClient;->getAdvertisingIdInfo(Landroid/content/Context;)Lcom/google/android/gms/ads/identifier/AdvertisingIdClient$Info;

    move-result-object v1

    .line 57
    .local v1, "info":Lcom/google/android/gms/ads/identifier/AdvertisingIdClient$Info;
    iget-object v2, p0, Ldev/cobalt/coat/AdvertisingId;->mAdvertisingIdInfoLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Lcom/google/android/gms/common/GooglePlayServicesNotAvailableException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lcom/google/android/gms/common/GooglePlayServicesRepairableException; {:try_start_0 .. :try_end_0} :catch_0

    .line 58
    :try_start_1
    iput-object v1, p0, Ldev/cobalt/coat/AdvertisingId;->mAdvertisingIdInfo:Lcom/google/android/gms/ads/identifier/AdvertisingIdClient$Info;

    .line 59
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 60
    :try_start_2
    const-string/jumbo v2, "starboard"

    const-string v3, "Successfully retrieved Advertising ID (IfA)."

    new-array v4, v0, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Ldev/cobalt/util/Log;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Lcom/google/android/gms/common/GooglePlayServicesNotAvailableException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Lcom/google/android/gms/common/GooglePlayServicesRepairableException; {:try_start_2 .. :try_end_2} :catch_0

    .line 65
    .end local v1    # "info":Lcom/google/android/gms/ads/identifier/AdvertisingIdClient$Info;
    goto :goto_1

    .line 59
    .restart local v1    # "info":Lcom/google/android/gms/ads/identifier/AdvertisingIdClient$Info;
    :catchall_0
    move-exception v3

    :try_start_3
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v3
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2
    .catch Lcom/google/android/gms/common/GooglePlayServicesNotAvailableException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Lcom/google/android/gms/common/GooglePlayServicesRepairableException; {:try_start_4 .. :try_end_4} :catch_0

    .line 61
    .end local v1    # "info":Lcom/google/android/gms/ads/identifier/AdvertisingIdClient$Info;
    :catch_0
    move-exception v1

    goto :goto_0

    :catch_1
    move-exception v1

    goto :goto_0

    :catch_2
    move-exception v1

    .line 64
    .local v1, "e":Ljava/lang/Exception;
    :goto_0
    const-string/jumbo v2, "starboard"

    const-string v3, "Failed to retrieve Advertising ID (IfA)."

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v2, v3, v0}, Ldev/cobalt/util/Log;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 66
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_1
    return-void
.end method


# virtual methods
.method public getId()Ljava/lang/String;
    .locals 4

    .line 70
    const-string v0, ""

    .line 71
    .local v0, "result":Ljava/lang/String;
    iget-object v1, p0, Ldev/cobalt/coat/AdvertisingId;->mAdvertisingIdInfoLock:Ljava/lang/Object;

    monitor-enter v1

    .line 72
    :try_start_0
    iget-object v2, p0, Ldev/cobalt/coat/AdvertisingId;->mAdvertisingIdInfo:Lcom/google/android/gms/ads/identifier/AdvertisingIdClient$Info;

    if-eqz v2, :cond_0

    .line 73
    iget-object v2, p0, Ldev/cobalt/coat/AdvertisingId;->mAdvertisingIdInfo:Lcom/google/android/gms/ads/identifier/AdvertisingIdClient$Info;

    invoke-virtual {v2}, Lcom/google/android/gms/ads/identifier/AdvertisingIdClient$Info;->getId()Ljava/lang/String;

    move-result-object v2

    move-object v0, v2

    .line 75
    :cond_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 76
    invoke-virtual {p0}, Ldev/cobalt/coat/AdvertisingId;->refresh()V

    .line 77
    const-string/jumbo v1, "starboard"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Returning IfA getId: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldev/cobalt/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 78
    return-object v0

    .line 75
    :catchall_0
    move-exception v2

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v2
.end method

.method public isLimitAdTrackingEnabled()Z
    .locals 5

    .line 82
    const/4 v0, 0x0

    .line 83
    .local v0, "result":Z
    iget-object v1, p0, Ldev/cobalt/coat/AdvertisingId;->mAdvertisingIdInfoLock:Ljava/lang/Object;

    monitor-enter v1

    .line 84
    :try_start_0
    iget-object v2, p0, Ldev/cobalt/coat/AdvertisingId;->mAdvertisingIdInfo:Lcom/google/android/gms/ads/identifier/AdvertisingIdClient$Info;

    if-eqz v2, :cond_0

    .line 85
    iget-object v2, p0, Ldev/cobalt/coat/AdvertisingId;->mAdvertisingIdInfo:Lcom/google/android/gms/ads/identifier/AdvertisingIdClient$Info;

    invoke-virtual {v2}, Lcom/google/android/gms/ads/identifier/AdvertisingIdClient$Info;->isLimitAdTrackingEnabled()Z

    move-result v2

    move v0, v2

    .line 87
    :cond_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 88
    invoke-virtual {p0}, Ldev/cobalt/coat/AdvertisingId;->refresh()V

    .line 89
    const-string/jumbo v1, "starboard"

    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Returning IfA LimitedAdTrackingEnabled: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldev/cobalt/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 90
    return v0

    .line 87
    :catchall_0
    move-exception v2

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v2
.end method

.method public refresh()V
    .locals 2

    return-void
.end method

.method public shutdown()V
    .locals 1

    .line 48
    iget-object v0, p0, Ldev/cobalt/coat/AdvertisingId;->mSingleThreadExecutor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 49
    return-void
.end method
