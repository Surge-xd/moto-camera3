# Reusable Motorola Camera 3 product integration.
MOTO_CAMERA3_PATH := $(patsubst %/,%,$(dir $(lastword $(MAKEFILE_LIST))))
PRODUCT_SOONG_NAMESPACES += $(MOTO_CAMERA3_PATH)

PRODUCT_PACKAGES += \
    MotCamera4 \
    MotCamera3AI \
    MotoSignatureApp \
    ImagerTuningV \
    libimgTuner_jni.motoimagetuner

PRODUCT_COPY_FILES += \
    $(MOTO_CAMERA3_PATH)/proprietary/framework/com.motorola.motosignature.jar:$(TARGET_COPY_OUT_SYSTEM)/framework/com.motorola.motosignature.jar \
    $(MOTO_CAMERA3_PATH)/proprietary/framework/moto-core_services.jar:$(TARGET_COPY_OUT_SYSTEM)/framework/moto-core_services.jar \
    $(MOTO_CAMERA3_PATH)/permissions/com.motorola.motosignature.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/com.motorola.motosignature.xml \
    $(MOTO_CAMERA3_PATH)/permissions/moto-core_services.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/moto-core_services.xml \
    $(MOTO_CAMERA3_PATH)/permissions/com.motorola.camera.platform.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/com.motorola.camera.platform.xml \
    $(MOTO_CAMERA3_PATH)/proprietary/framework/com.motorola.imager.v.jar:$(TARGET_COPY_OUT_SYSTEM_EXT)/framework/com.motorola.imager.v.jar \
    $(MOTO_CAMERA3_PATH)/proprietary/framework/com.motorola.libimgTuner.jar:$(TARGET_COPY_OUT_SYSTEM_EXT)/framework/com.motorola.libimgTuner.jar \
    $(MOTO_CAMERA3_PATH)/public.libraries-motoimagetuner.txt:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/public.libraries-motoimagetuner.txt \
    $(MOTO_CAMERA3_PATH)/permissions/com.motorola.imager.v.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/permissions/com.motorola.imager.v.xml \
    $(MOTO_CAMERA3_PATH)/permissions/com.motorola.libimgTuner.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/permissions/com.motorola.libimgTuner.xml \
    $(MOTO_CAMERA3_PATH)/permissions/com.motorola.imagertuning.v.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/permissions/com.motorola.imagertuning.v.xml \
    $(MOTO_CAMERA3_PATH)/permissions/com.motorola.imagertuning.v.lyriq.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/permissions/com.motorola.imagertuning.v.lyriq.xml \
    $(MOTO_CAMERA3_PATH)/permissions/privapp-permissions-com.motorola.imagertuning.v.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/permissions/privapp-permissions-com.motorola.imagertuning.v.xml \
    $(MOTO_CAMERA3_PATH)/permissions/com.motorola.camera3.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/com.motorola.camera3.xml \
    $(MOTO_CAMERA3_PATH)/permissions/com.motorola.camera3.lyriq.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/com.motorola.camera3.lyriq.xml \
    $(MOTO_CAMERA3_PATH)/permissions/com.motorola.camera3.content.ai.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/com.motorola.camera3.content.ai.xml \
    $(MOTO_CAMERA3_PATH)/permissions/com.motorola.camera3.lens.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/com.motorola.camera3.lens.xml \
    $(MOTO_CAMERA3_PATH)/permissions/privapp-permissions-com.motorola.camera3.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/privapp-permissions-com.motorola.camera3.xml \
    $(MOTO_CAMERA3_PATH)/permissions/deviceowner-configuration-com.motorola.camera3.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/deviceowner-configuration-com.motorola.camera3.xml \
    $(MOTO_CAMERA3_PATH)/sysconfig/hiddenapi-whitelist-com.motorola.camera3.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/sysconfig/hiddenapi-whitelist-com.motorola.camera3.xml \
    $(MOTO_CAMERA3_PATH)/sysconfig/initial-package-stopped-states-com.motorola.camera3.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/sysconfig/initial-package-stopped-states-com.motorola.camera3.xml \
    $(MOTO_CAMERA3_PATH)/init/init.motcamera3.lens.rc:$(TARGET_COPY_OUT_PRODUCT)/etc/init/init.motcamera3.lens.rc \
    $(MOTO_CAMERA3_PATH)/init/init.moto-camera3-imager.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/init.moto-camera3-imager.rc \
    $(MOTO_CAMERA3_PATH)/proprietary/prebuilt/MotoSettingsProviderOverlayDPPCamera.apk:$(TARGET_COPY_OUT_PRODUCT)/overlay/MotoSettingsProviderOverlayDPPCamera.apk
