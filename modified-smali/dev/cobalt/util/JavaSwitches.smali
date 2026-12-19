.class public Ldev/cobalt/util/JavaSwitches;
.super Ljava/lang/Object;
.source "JavaSwitches.java"


# annotations
.annotation runtime Lorg/jni_zero/JNINamespace;
    value = "cobalt"
.end annotation


# static fields
.field public static final ALLOW_CRITICAL_MEMORY_PRESSURE_HANDLING_IN_FOREGROUND:Ljava/lang/String; = "AllowCriticalMemoryPressureHandlingInForeground"

.field public static final AREA_BASED_VIDEO_BUFFER_BUDGET:Ljava/lang/String; = "AreaBasedVideoBufferBudget"

.field public static final AVOID_CC_REUSE_RESOURCE:Ljava/lang/String; = "AvoidCCReuseResource"

.field public static final COBALT_BYPASS_HTML_PRELOAD_SCANNER:Ljava/lang/String; = "CobaltBypassHTMLPreloadScanner"

.field public static final COBALT_BYPASS_RESOURCE_LOAD_SCHEDULER:Ljava/lang/String; = "CobaltBypassResourceLoadScheduler"

.field public static final COBALT_DYNAMIC_MOJO_PIPE_MEDIA_SIZE:Ljava/lang/String; = "CobaltDynamicMojoPipeMediaSize"

.field public static final COBALT_DYNAMIC_MOJO_PIPE_SUBRESOURCE_SIZE:Ljava/lang/String; = "CobaltDynamicMojoPipeSubresourceSize"

.field public static final DECODED_IMAGE_WORKING_SET_BUDGET_BYTES:Ljava/lang/String; = "DecodedImageWorkingSetBudgetBytes"

.field public static final DEFAULT_DISABLE_QUIC:Ljava/lang/String; = "--disable-quic"

.field public static final DEFAULT_FORCE_DEVICE_SCALE_FACTOR:Ljava/lang/String; = "1"

.field public static final DEFAULT_FORCE_GPU_MEM_AVAILABLE_MB:Ljava/lang/String; = "32"

.field public static final DEFAULT_INITIAL_OLD_SPACE_SIZE:Ljava/lang/String; = "32"

.field public static final DEFAULT_MAX_OLD_SPACE_SIZE:Ljava/lang/String; = "160"

.field public static final DEFER_V8_CODE_CACHE_WRITE:Ljava/lang/String; = "DeferV8CodeCacheWrite"

.field public static final DISABLE_GPU_MEMORY_BUFFER_COMPOSITOR_RESOURCES:Ljava/lang/String; = "DisableGpuMemoryBufferCompositorResources"

.field public static final DISABLE_LESS_AGGRESSIVE_PARKABLE_STRING:Ljava/lang/String; = "DisableLessAggressiveParkableString"

.field public static final DISABLE_LOW_END_DEVICE_MODE:Ljava/lang/String; = "DisableLowEndDeviceMode"

.field public static final DISABLE_STARTUP_GUARD:Ljava/lang/String; = "DisableStartupGuard"

.field public static final ENABLE_ACTIVITY_LIFECYCLE_COORDINATION:Ljava/lang/String; = "EnableActivityLifecycleCoordination"

.field public static final ENABLE_COBALT_CONTENT_LENGTH_AWARE_MOJO_PIPE_SIZING:Ljava/lang/String; = "EnableCobaltContentLengthAwareMojoPipeSizing"

.field public static final ENABLE_COBALT_DYNAMIC_MOJO_PIPE_SIZING:Ljava/lang/String; = "EnableCobaltDynamicMojoPipeSizing"

.field public static final ENABLE_COBALT_MMAP_FONT_CACHE:Ljava/lang/String; = "EnableCobaltMmapFontCache"

.field public static final ENABLE_FREEZE:Ljava/lang/String; = "EnableFreeze"

.field public static final ENABLE_LOW_END_DEVICE_MODE_SWITCH:Ljava/lang/String; = "--enable-low-end-device-mode"

.field public static final ENABLE_MODERATE_MEMORY_PRESSURE:Ljava/lang/String; = "EnableModerateMemoryPressure"

.field public static final ENABLE_QUIC:Ljava/lang/String; = "EnableQUIC"

.field public static final ENABLE_SCALING_CLIPPED_IMAGES:Ljava/lang/String; = "EnableScalingClippedImages"

.field public static final EVICT_MEMORY_CACHE_ON_CRITICAL_MEMORY_PRESSURE:Ljava/lang/String; = "EvictMemoryCacheOnCriticalMemoryPressure"

.field public static final FORCE_720P_UI_ON_1GB_DEVICES:Ljava/lang/String; = "Force720pUiOn1GbDevices"

.field public static final FORCE_GPU_MEM_AVAILABLE_MB:Ljava/lang/String; = "ForceGpuMemAvailableMb"

.field public static final GPU_IMAGE_CACHE_LIMIT_ITEMS:Ljava/lang/String; = "GpuImageCacheLimitItems"

.field public static final INTEREST_AREA_SIZE_IN_PIXELS:Ljava/lang/String; = "InterestAreaSizeInPixels"

.field public static final LIMIT_IMAGE_DECODE_CACHE_SIZE_MB:Ljava/lang/String; = "LimitImageDecodeCacheSizeMb"

.field public static final MAX_HTTP_CACHE_SIZE:Ljava/lang/String; = "MaxHttpCacheSize"

.field public static final MEMORY_PRESSURE_COOLDOWN_IN_SECONDS:Ljava/lang/String; = "MemoryPressureCooldownInSeconds"

.field public static final RECLAIM_DELAY_IN_SECONDS:Ljava/lang/String; = "ReclaimDelayInSeconds"

.field public static final STARTUP_GUARD_INTERVAL_IN_SECONDS:Ljava/lang/String; = "StartupGuardIntervalInSeconds"

.field private static final TAG:Ljava/lang/String; = "JavaSwitches"

.field public static final USE_MINOR_MS_FOR_MINOR_GC:Ljava/lang/String; = "UseMinorMSForMinorGC"

.field public static final USE_STARBOARD_LIFECYCLE:Ljava/lang/String; = "UseStarboardLifeCycle"

.field public static final USE_STARBOARD_LIFECYCLE_SWITCH:Ljava/lang/String; = "use-starboard-lifecycle"

.field public static final V8_DISABLE_SPARKPLUG:Ljava/lang/String; = "V8DisableSparkplug"

.field public static final V8_INITIAL_OLD_SPACE_SIZE:Ljava/lang/String; = "V8InitialOldSpaceSize"

.field public static final V8_MAX_OLD_SPACE_SIZE:Ljava/lang/String; = "V8MaxOldSpaceSize"

.field public static final V8_SET_BYTECODE_OLD_TIME:Ljava/lang/String; = "V8SetBytecodeOldTime"

.field private static sOverrideForTesting:Ljava/lang/Boolean;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getDefaultCommandLineArgs()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 291
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 292
    .local v0, "defaultArgs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const-string v1, "--disable-quic"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 293
    const-string v1, "--enable-low-end-device-mode"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 294
    const-string v1, "arm64"

    invoke-static {}, Lorg/chromium/base/BuildInfo;->getArch()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string/jumbo v1, "x86_64"

    invoke-static {}, Lorg/chromium/base/BuildInfo;->getArch()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 295
    const-string v1, "--force-gpu-mem-available-mb=32"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 297
    :cond_0
    const-string v1, "--js-flags=--initial-old-space-size=32;--max-old-space-size=160"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 302
    const-string v1, "--force-device-scale-factor=1"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 303
    return-object v0
.end method

.method public static getExtraCommandLineArgs(Ljava/util/Map;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "javaSwitches"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 307
    .local p0, "javaSwitches":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-static {}, Ldev/cobalt/util/JavaSwitches;->shouldApplyExperimentConfigs()Z

    move-result v0

    invoke-static {p0, v0}, Ldev/cobalt/util/JavaSwitches;->getExtraCommandLineArgs(Ljava/util/Map;Z)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public static getExtraCommandLineArgs(Ljava/util/Map;Z)Ljava/util/List;
    .locals 21
    .param p1, "shouldApplyExperimentConfigs"    # Z
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "javaSwitches",
            "shouldApplyExperimentConfigs"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;Z)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 312
    .local p0, "javaSwitches":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    if-nez p1, :cond_0

    .line 313
    invoke-static {}, Ldev/cobalt/util/JavaSwitches;->getDefaultCommandLineArgs()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 316
    :cond_0
    if-nez p0, :cond_1

    .line 317
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    .end local p0    # "javaSwitches":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .local v0, "javaSwitches":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    goto :goto_0

    .line 316
    .end local v0    # "javaSwitches":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local p0    # "javaSwitches":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    :cond_1
    move-object/from16 v0, p0

    .line 320
    .end local p0    # "javaSwitches":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v0    # "javaSwitches":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    :goto_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 321
    .local v1, "extraCommandLineArgs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v2, Ljava/util/StringJoiner;

    const-string v3, ";"

    invoke-direct {v2, v3}, Ljava/util/StringJoiner;-><init>(Ljava/lang/CharSequence;)V

    .line 323
    .local v2, "jsFlags":Ljava/util/StringJoiner;
    const-string v3, "EnableQUIC"

    invoke-interface {v0, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 324
    const-string v3, "--disable-quic"

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 330
    :cond_2
    const-string v3, "DisableLowEndDeviceMode"

    invoke-interface {v0, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 331
    const-string v3, "--enable-low-end-device-mode"

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 334
    :cond_3
    const-string v3, "UseMinorMSForMinorGC"

    invoke-interface {v0, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 335
    const-string v3, "--minor-ms"

    invoke-virtual {v2, v3}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 336
    const-string v3, "--minor-ms-min-new-space-capacity-for-concurrent-marking-mb=0"

    invoke-virtual {v2, v3}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 339
    :cond_4
    const-string v3, "V8SetBytecodeOldTime"

    invoke-static {v0, v3}, Ldev/cobalt/util/JavaSwitches;->getSanitizedNumericValue(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 340
    .local v3, "oldTime":Ljava/lang/String;
    if-eqz v3, :cond_5

    .line 341
    const-string v4, "--flush-bytecode"

    invoke-virtual {v2, v4}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 342
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "--bytecode-old-time="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 345
    :cond_5
    nop

    .line 346
    const-string v4, "V8InitialOldSpaceSize"

    invoke-static {v0, v4}, Ldev/cobalt/util/JavaSwitches;->getSanitizedNumericValue(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 347
    .local v4, "initialOldSpace":Ljava/lang/String;
    if-eqz v4, :cond_6

    .line 348
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "--initial-old-space-size="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    goto :goto_1

    .line 350
    :cond_6
    const-string v5, "--initial-old-space-size=32"

    invoke-virtual {v2, v5}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 353
    :goto_1
    const-string v5, "V8DisableSparkplug"

    invoke-interface {v0, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_7

    .line 354
    const-string v5, "--no-sparkplug"

    invoke-virtual {v2, v5}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 357
    :cond_7
    const-string v5, "V8MaxOldSpaceSize"

    invoke-static {v0, v5}, Ldev/cobalt/util/JavaSwitches;->getSanitizedNumericValue(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 358
    .local v5, "maxOldSpace":Ljava/lang/String;
    if-eqz v5, :cond_8

    .line 359
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "--max-old-space-size="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    goto :goto_2

    .line 361
    :cond_8
    const-string v6, "--max-old-space-size=160"

    invoke-virtual {v2, v6}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 364
    :goto_2
    nop

    .line 365
    const-string v6, "ForceGpuMemAvailableMb"

    invoke-static {v0, v6}, Ldev/cobalt/util/JavaSwitches;->getSanitizedNumericValue(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 366
    .local v6, "forceGpuMem":Ljava/lang/String;
    if-eqz v6, :cond_9

    .line 367
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "--force-gpu-mem-available-mb="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 368
    :cond_9
    const-string v7, "arm64"

    invoke-static {}, Lorg/chromium/base/BuildInfo;->getArch()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_a

    const-string/jumbo v7, "x86_64"

    invoke-static {}, Lorg/chromium/base/BuildInfo;->getArch()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_a

    .line 369
    const-string v7, "--force-gpu-mem-available-mb=32"

    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 373
    :cond_a
    :goto_3
    const-string v7, "DisableGpuMemoryBufferCompositorResources"

    invoke-interface {v0, v7}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_b

    .line 374
    const-string v7, "--disable-gpu-memory-buffer-compositor-resources"

    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 377
    :cond_b
    const-string v7, "GpuImageCacheLimitItems"

    invoke-static {v0, v7}, Ldev/cobalt/util/JavaSwitches;->getSanitizedNumericValue(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 378
    .local v7, "limit":Ljava/lang/String;
    if-eqz v7, :cond_c

    .line 379
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "--cc-image-cache-limit-items="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 382
    :cond_c
    nop

    .line 383
    const-string v8, "LimitImageDecodeCacheSizeMb"

    invoke-static {v0, v8}, Ldev/cobalt/util/JavaSwitches;->getSanitizedNumericValue(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 384
    .local v8, "decodeLimit":Ljava/lang/String;
    if-eqz v8, :cond_d

    .line 385
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "--cc-image-cache-limit-mbs="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v1, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 388
    :cond_d
    nop

    .line 389
    const-string v9, "DecodedImageWorkingSetBudgetBytes"

    invoke-static {v0, v9}, Ldev/cobalt/util/JavaSwitches;->getSanitizedNumericValue(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 390
    .local v9, "budget":Ljava/lang/String;
    if-eqz v9, :cond_e

    .line 391
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "--decoded-image-working-set-budget-bytes="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v1, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 394
    :cond_e
    const-string v10, "EnableScalingClippedImages"

    invoke-interface {v0, v10}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_f

    .line 395
    const-string v10, "--enable-scaling-clipped-images"

    invoke-interface {v1, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 398
    :cond_f
    new-instance v10, Ljava/util/StringJoiner;

    const-string v11, "/"

    invoke-direct {v10, v11}, Ljava/util/StringJoiner;-><init>(Ljava/lang/CharSequence;)V

    .line 399
    .local v10, "mojoPipeParams":Ljava/util/StringJoiner;
    nop

    .line 400
    const-string v12, "CobaltDynamicMojoPipeSubresourceSize"

    invoke-static {v0, v12}, Ldev/cobalt/util/JavaSwitches;->getSanitizedNumericValue(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 402
    .local v12, "subresourceSize":Ljava/lang/String;
    if-eqz v12, :cond_10

    .line 403
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v14, "subresource_size/"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v10, v13}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 406
    :cond_10
    nop

    .line 407
    const-string v13, "CobaltDynamicMojoPipeMediaSize"

    invoke-static {v0, v13}, Ldev/cobalt/util/JavaSwitches;->getSanitizedNumericValue(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 408
    .local v13, "mediaSize":Ljava/lang/String;
    if-eqz v13, :cond_11

    .line 409
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "media_size/"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v10, v14}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 412
    :cond_11
    const-string v14, "EnableCobaltDynamicMojoPipeSizing"

    invoke-interface {v0, v14}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_13

    .line 413
    invoke-virtual {v10}, Ljava/util/StringJoiner;->length()I

    move-result v14

    if-lez v14, :cond_12

    goto :goto_4

    :cond_12
    move-object/from16 p0, v2

    goto :goto_5

    .line 414
    :cond_13
    :goto_4
    invoke-virtual {v10}, Ljava/util/StringJoiner;->length()I

    move-result v14

    if-lez v14, :cond_14

    .line 415
    nop

    .line 416
    invoke-virtual {v10}, Ljava/util/StringJoiner;->toString()Ljava/lang/String;

    move-result-object v14

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 p0, v2

    .end local v2    # "jsFlags":Ljava/util/StringJoiner;
    .local p0, "jsFlags":Ljava/util/StringJoiner;
    const-string v2, "--enable-features=CobaltDynamicMojoPipeSizing:"

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 415
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 418
    .end local p0    # "jsFlags":Ljava/util/StringJoiner;
    .restart local v2    # "jsFlags":Ljava/util/StringJoiner;
    :cond_14
    move-object/from16 p0, v2

    .end local v2    # "jsFlags":Ljava/util/StringJoiner;
    .restart local p0    # "jsFlags":Ljava/util/StringJoiner;
    const-string v2, "--enable-features=CobaltDynamicMojoPipeSizing"

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 422
    :goto_5
    const-string v2, "EnableCobaltContentLengthAwareMojoPipeSizing"

    invoke-interface {v0, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_15

    .line 424
    const-string v2, "--enable-features=CobaltContentLengthAwareMojoPipeSizing"

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 427
    :cond_15
    new-instance v2, Ljava/util/StringJoiner;

    invoke-direct {v2, v11}, Ljava/util/StringJoiner;-><init>(Ljava/lang/CharSequence;)V

    .line 428
    .local v2, "featureParams":Ljava/util/StringJoiner;
    nop

    .line 429
    const-string v11, "InterestAreaSizeInPixels"

    invoke-static {v0, v11}, Ldev/cobalt/util/JavaSwitches;->getSanitizedNumericValue(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 430
    .local v11, "interestAreaSize":Ljava/lang/String;
    if-eqz v11, :cond_16

    .line 431
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v15, "size_in_pixels/"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v2, v14}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 434
    :cond_16
    nop

    .line 435
    const-string v14, "ReclaimDelayInSeconds"

    invoke-static {v0, v14}, Ldev/cobalt/util/JavaSwitches;->getSanitizedNumericValue(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 436
    .local v14, "reclaimDelay":Ljava/lang/String;
    if-eqz v14, :cond_17

    .line 437
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v16, v3

    .end local v3    # "oldTime":Ljava/lang/String;
    .local v16, "oldTime":Ljava/lang/String;
    const-string v3, "reclaim_delay_s/"

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    goto :goto_6

    .line 436
    .end local v16    # "oldTime":Ljava/lang/String;
    .restart local v3    # "oldTime":Ljava/lang/String;
    :cond_17
    move-object/from16 v16, v3

    .line 440
    .end local v3    # "oldTime":Ljava/lang/String;
    .restart local v16    # "oldTime":Ljava/lang/String;
    :goto_6
    invoke-virtual {v2}, Ljava/util/StringJoiner;->length()I

    move-result v3

    if-lez v3, :cond_18

    .line 441
    invoke-virtual {v2}, Ljava/util/StringJoiner;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v17, v2

    .end local v2    # "featureParams":Ljava/util/StringJoiner;
    .local v17, "featureParams":Ljava/util/StringJoiner;
    const-string v2, "--enable-features=SmallerInterestArea:"

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_7

    .line 440
    .end local v17    # "featureParams":Ljava/util/StringJoiner;
    .restart local v2    # "featureParams":Ljava/util/StringJoiner;
    :cond_18
    move-object/from16 v17, v2

    .line 444
    .end local v2    # "featureParams":Ljava/util/StringJoiner;
    .restart local v17    # "featureParams":Ljava/util/StringJoiner;
    :goto_7
    const-string v2, "DeferV8CodeCacheWrite"

    invoke-interface {v0, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_19

    .line 445
    const-string v2, "--defer-v8-code-cache-write"

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 448
    :cond_19
    nop

    .line 449
    const-string v2, "MaxHttpCacheSize"

    invoke-static {v0, v2}, Ldev/cobalt/util/JavaSwitches;->getSanitizedNumericValue(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 450
    .local v2, "maxHttpCacheSize":Ljava/lang/String;
    if-eqz v2, :cond_1a

    .line 451
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "--max-http-cache-size="

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 454
    :cond_1a
    invoke-virtual/range {p0 .. p0}, Ljava/util/StringJoiner;->length()I

    move-result v3

    if-lez v3, :cond_1b

    .line 455
    invoke-virtual/range {p0 .. p0}, Ljava/util/StringJoiner;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v18, v2

    .end local v2    # "maxHttpCacheSize":Ljava/lang/String;
    .local v18, "maxHttpCacheSize":Ljava/lang/String;
    const-string v2, "--js-flags="

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_8

    .line 454
    .end local v18    # "maxHttpCacheSize":Ljava/lang/String;
    .restart local v2    # "maxHttpCacheSize":Ljava/lang/String;
    :cond_1b
    move-object/from16 v18, v2

    .line 458
    .end local v2    # "maxHttpCacheSize":Ljava/lang/String;
    .restart local v18    # "maxHttpCacheSize":Ljava/lang/String;
    :goto_8
    const-string v2, "AvoidCCReuseResource"

    invoke-interface {v0, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1c

    .line 459
    const-string v2, "--avoid-cc-reuse-resource"

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 462
    :cond_1c
    const-string v2, "CobaltBypassResourceLoadScheduler"

    invoke-interface {v0, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1d

    .line 463
    const-string v2, "--enable-features=CobaltBypassResourceLoadScheduler"

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 467
    :cond_1d
    const-string v2, "CobaltBypassHTMLPreloadScanner"

    invoke-interface {v0, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    .line 468
    const-string v2, "--enable-features=CobaltBypassHTMLPreloadScanner"

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 472
    :cond_1e
    const-string v2, "EnableCobaltMmapFontCache"

    invoke-interface {v0, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1f

    .line 473
    const-string v2, "--enable-features=CobaltMmapFontCache"

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 476
    :cond_1f
    const-string v2, "AreaBasedVideoBufferBudget"

    invoke-interface {v0, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_20

    .line 477
    const-string v2, "--enable-features=AreaBasedVideoBufferBudget"

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 480
    :cond_20
    const-string v2, "AllowCriticalMemoryPressureHandlingInForeground"

    invoke-interface {v0, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_21

    .line 482
    const-string v2, "--allow-critical-memory-pressure-handling-in-foreground"

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 485
    :cond_21
    const-string v2, "EvictMemoryCacheOnCriticalMemoryPressure"

    invoke-interface {v0, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 486
    const-string v2, "--enable-features=EvictMemoryCacheOnCriticalMemoryPressure"

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 490
    :cond_22
    const-string v2, "DisableLessAggressiveParkableString"

    invoke-interface {v0, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_23

    .line 491
    const-string v2, "--disable-features=LessAggressiveParkableString"

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 494
    :cond_23
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 495
    .local v2, "enabledMemoryPressureFeatures":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const-string v3, "EnableModerateMemoryPressure"

    invoke-interface {v0, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_24

    .line 496
    const-string v3, "CobaltEnableModerateMemoryPressure"

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 498
    :cond_24
    const-string v3, "MemoryPressureCooldownInSeconds"

    invoke-interface {v0, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_27

    .line 499
    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 500
    .local v3, "cooldown":Ljava/lang/String;
    if-eqz v3, :cond_26

    .line 501
    const-string v15, "[^0-9]"

    move-object/from16 v19, v4

    .end local v4    # "initialOldSpace":Ljava/lang/String;
    .local v19, "initialOldSpace":Ljava/lang/String;
    const-string v4, ""

    invoke-virtual {v3, v15, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 502
    .local v4, "cooldownVal":Ljava/lang/String;
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-nez v15, :cond_25

    .line 503
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v20, v3

    .end local v3    # "cooldown":Ljava/lang/String;
    .local v20, "cooldown":Ljava/lang/String;
    const-string v3, "CobaltMemoryPressureCooldown:cooldown-seconds/"

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_9

    .line 502
    .end local v20    # "cooldown":Ljava/lang/String;
    .restart local v3    # "cooldown":Ljava/lang/String;
    :cond_25
    move-object/from16 v20, v3

    .end local v3    # "cooldown":Ljava/lang/String;
    .restart local v20    # "cooldown":Ljava/lang/String;
    goto :goto_9

    .line 500
    .end local v19    # "initialOldSpace":Ljava/lang/String;
    .end local v20    # "cooldown":Ljava/lang/String;
    .restart local v3    # "cooldown":Ljava/lang/String;
    .local v4, "initialOldSpace":Ljava/lang/String;
    :cond_26
    move-object/from16 v20, v3

    move-object/from16 v19, v4

    .end local v3    # "cooldown":Ljava/lang/String;
    .end local v4    # "initialOldSpace":Ljava/lang/String;
    .restart local v19    # "initialOldSpace":Ljava/lang/String;
    .restart local v20    # "cooldown":Ljava/lang/String;
    goto :goto_9

    .line 498
    .end local v19    # "initialOldSpace":Ljava/lang/String;
    .end local v20    # "cooldown":Ljava/lang/String;
    .restart local v4    # "initialOldSpace":Ljava/lang/String;
    :cond_27
    move-object/from16 v19, v4

    .line 508
    .end local v4    # "initialOldSpace":Ljava/lang/String;
    .restart local v19    # "initialOldSpace":Ljava/lang/String;
    :goto_9
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_28

    .line 509
    nop

    .line 510
    const-string v3, ","

    invoke-static {v3, v2}, Lorg/chromium/url/Origin$$ExternalSyntheticBackport0;->m(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "--enable-features="

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 509
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 516
    :cond_28
    const-string v3, "UseStarboardLifeCycle"

    invoke-interface {v0, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_29

    .line 517
    const-string v3, "--use-starboard-lifecycle"

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 520
    :cond_29
    const-string v3, "EnableActivityLifecycleCoordination"

    invoke-interface {v0, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2a

    .line 521
    const-string v3, "--enable-activity-lifecycle-coordination"

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 524
    :cond_2a
    const-string v3, "Force720pUiOn1GbDevices"

    invoke-interface {v0, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2b

    .line 525
    invoke-static {}, Ldev/cobalt/util/DeviceUtil;->is1GbDevice()Z

    move-result v3

    if-eqz v3, :cond_2b

    .line 526
    invoke-static {}, Ldev/cobalt/util/DeviceUtil;->isDisplayAtLeast1080p()Z

    move-result v3

    if-eqz v3, :cond_2b

    .line 527
    const-string v3, "--force-device-scale-factor=1.5"

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_a

    .line 529
    :cond_2b
    const-string v3, "--force-device-scale-factor=1"

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 532
    :goto_a
    return-object v1
.end method

.method private static getSanitizedNumericValue(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .param p1, "key"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "javaSwitches",
            "key"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 536
    .local p0, "javaSwitches":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 537
    return-object v0

    .line 539
    :cond_0
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 540
    .local v1, "val":Ljava/lang/String;
    if-nez v1, :cond_1

    .line 541
    return-object v0

    .line 543
    :cond_1
    const-string v2, "[^0-9]"

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 544
    .local v2, "digits":Ljava/lang/String;
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_0

    :cond_2
    move-object v0, v2

    :goto_0
    return-object v0
.end method

.method private static readCrashStreakEmptyConfigThreshold(Ljava/io/File;)I
    .locals 6
    .param p0, "cacheDir"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cacheDir"
        }
    .end annotation

    .line 253
    new-instance v0, Ljava/io/File;

    const-string v1, "Experiment Config"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 254
    .local v0, "expFile":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    const/4 v2, 0x4

    if-nez v1, :cond_0

    .line 255
    return v2

    .line 257
    :cond_0
    invoke-static {v0}, Ldev/cobalt/util/JavaSwitches;->readFileToString(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    .line 258
    .local v1, "expContent":Ljava/lang/String;
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_0

    .line 262
    :cond_1
    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 263
    .local v3, "expJson":Lorg/json/JSONObject;
    const-string v4, "finch_parameters"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    .line 264
    .local v4, "finchParams":Lorg/json/JSONObject;
    if-nez v4, :cond_2

    .line 265
    return v2

    .line 267
    :cond_2
    const-string v5, "crash_streak_empty_config_threshold"

    invoke-virtual {v4, v5, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v2

    .line 270
    .end local v3    # "expJson":Lorg/json/JSONObject;
    .end local v4    # "finchParams":Lorg/json/JSONObject;
    :catch_0
    move-exception v3

    .line 271
    .local v3, "e":Ljava/lang/Exception;
    return v2

    .line 259
    .end local v3    # "e":Ljava/lang/Exception;
    :cond_3
    :goto_0
    return v2
.end method

.method private static readFileToString(Ljava/io/File;)Ljava/lang/String;
    .locals 5
    .param p0, "file"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "file"
        }
    .end annotation

    .line 276
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 277
    .local v0, "sb":Ljava/lang/StringBuilder;
    :try_start_0
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 281
    .local v1, "reader":Ljava/io/BufferedReader;
    :goto_0
    :try_start_1
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    move-object v3, v2

    .local v3, "line":Ljava/lang/String;
    if-eqz v2, :cond_0

    .line 282
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 284
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 285
    :try_start_2
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 284
    return-object v2

    .line 277
    .end local v3    # "line":Ljava/lang/String;
    :catchall_0
    move-exception v2

    :try_start_3
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v3

    :try_start_4
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "sb":Ljava/lang/StringBuilder;
    .end local p0    # "file":Ljava/io/File;
    :goto_1
    throw v2
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 285
    .end local v1    # "reader":Ljava/io/BufferedReader;
    .restart local v0    # "sb":Ljava/lang/StringBuilder;
    .restart local p0    # "file":Ljava/io/File;
    :catch_0
    move-exception v1

    .line 286
    .local v1, "e":Ljava/lang/Exception;
    const/4 v2, 0x0

    return-object v2
.end method

.method public static setOverrideForTesting(Ljava/lang/Boolean;)V
    .locals 0
    .param p0, "override"    # Ljava/lang/Boolean;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "override"
        }
    .end annotation

    .line 181
    sput-object p0, Ldev/cobalt/util/JavaSwitches;->sOverrideForTesting:Ljava/lang/Boolean;

    .line 182
    return-void
.end method

.method public static shouldApplyExperimentConfigs()Z
    .locals 12

    .line 186
    sget-object v0, Ldev/cobalt/util/JavaSwitches;->sOverrideForTesting:Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    .line 187
    sget-object v0, Ldev/cobalt/util/JavaSwitches;->sOverrideForTesting:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    .line 194
    :cond_0
    const/4 v0, 0x1

    :try_start_0
    invoke-static {}, Lorg/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_1

    .line 195
    return v0

    .line 197
    :cond_1
    invoke-static {}, Lorg/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    .line 198
    .local v1, "cacheDir":Ljava/io/File;
    if-nez v1, :cond_2

    .line 199
    return v0

    .line 204
    :cond_2
    new-instance v2, Ljava/io/File;

    const-string v3, "Variations"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 205
    .local v2, "beaconFile":Ljava/io/File;
    const/4 v3, 0x1

    .line 206
    .local v3, "isBeaconFormat":Z
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_3

    .line 207
    new-instance v4, Ljava/io/File;

    const-string v5, "Metrics Config"

    invoke-direct {v4, v1, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v2, v4

    .line 208
    const/4 v3, 0x0

    .line 209
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_3

    .line 210
    return v0

    .line 213
    :cond_3
    invoke-static {v2}, Ldev/cobalt/util/JavaSwitches;->readFileToString(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    .line 214
    .local v4, "content":Ljava/lang/String;
    if-eqz v4, :cond_9

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_4

    goto :goto_1

    .line 218
    :cond_4
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 219
    .local v5, "json":Lorg/json/JSONObject;
    const-string/jumbo v6, "variations_crash_streak"

    const/4 v7, 0x0

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    .line 221
    .local v6, "crashStreak":I
    const/4 v8, 0x1

    .line 222
    .local v8, "exitedCleanly":Z
    if-eqz v3, :cond_5

    .line 223
    const-string/jumbo v9, "user_experience_metrics.stability.exited_cleanly"

    invoke-virtual {v5, v9, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v9

    move v8, v9

    goto :goto_0

    .line 225
    :cond_5
    const-string/jumbo v9, "user_experience_metrics"

    invoke-virtual {v5, v9}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v9

    .line 226
    .local v9, "userExp":Lorg/json/JSONObject;
    if-eqz v9, :cond_6

    .line 227
    const-string/jumbo v10, "stability"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v10

    .line 228
    .local v10, "stability":Lorg/json/JSONObject;
    if-eqz v10, :cond_6

    .line 229
    const-string v11, "exited_cleanly"

    invoke-virtual {v10, v11, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v11

    move v8, v11

    .line 238
    .end local v9    # "userExp":Lorg/json/JSONObject;
    .end local v10    # "stability":Lorg/json/JSONObject;
    :cond_6
    :goto_0
    if-nez v8, :cond_7

    .line 239
    add-int/lit8 v6, v6, 0x1

    .line 242
    :cond_7
    invoke-static {v1}, Ldev/cobalt/util/JavaSwitches;->readCrashStreakEmptyConfigThreshold(Ljava/io/File;)I

    move-result v9
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 243
    .local v9, "threshold":I
    if-lt v6, v9, :cond_8

    .line 244
    return v7

    .line 248
    .end local v1    # "cacheDir":Ljava/io/File;
    .end local v2    # "beaconFile":Ljava/io/File;
    .end local v3    # "isBeaconFormat":Z
    .end local v4    # "content":Ljava/lang/String;
    .end local v5    # "json":Lorg/json/JSONObject;
    .end local v6    # "crashStreak":I
    .end local v8    # "exitedCleanly":Z
    .end local v9    # "threshold":I
    :cond_8
    goto :goto_2

    .line 215
    .restart local v1    # "cacheDir":Ljava/io/File;
    .restart local v2    # "beaconFile":Ljava/io/File;
    .restart local v3    # "isBeaconFormat":Z
    .restart local v4    # "content":Ljava/lang/String;
    :cond_9
    :goto_1
    return v0

    .line 246
    .end local v1    # "cacheDir":Ljava/io/File;
    .end local v2    # "beaconFile":Ljava/io/File;
    .end local v3    # "isBeaconFormat":Z
    .end local v4    # "content":Ljava/lang/String;
    :catch_0
    move-exception v1

    .line 247
    .local v1, "e":Ljava/lang/Exception;
    const-string v2, "JavaSwitches"

    const-string v3, "Failed to read crash streak or experiment config from disk"

    invoke-static {v2, v3, v1}, Lorg/chromium/base/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 249
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_2
    return v0
.end method
