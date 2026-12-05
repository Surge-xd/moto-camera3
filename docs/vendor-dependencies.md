# Vendor dependencies

The Camera app integration is only one layer of the stock camera stack. The matching lyriq vendor tree must provide the MediaTek camera provider/HAL, ISP/3A implementation, sensor libraries/tuning, and Motorola's Image Tuning AIDL service.

## Required service components

| Vendor path | Purpose |
|---|---|
| `vendor/bin/hw/camerahalserver` | MediaTek camera HAL server |
| `vendor/bin/hw/motorola.hardware.camera.imgtuner.aidl-service` | Motorola Image Tuning AIDL service |
| `vendor/etc/init/camerahalserver.rc` | Camera HAL init declaration |
| `vendor/etc/init/motorola.hardware.camera.imgtuner.aidl-service.rc` | Image Tuning service init declaration |
| `vendor/etc/vintf/manifest/motorola.hardware.camera.imgtuner.aidl.xml` | Image Tuning AIDL VINTF declaration |
| `vendor/lib64/motorola.hardware.camera.imgtuner.aidl-V1-ndk.so` | Image Tuning AIDL NDK interface |
| `vendor/lib64/hw/android.hardware.camera.provider@2.6-impl-mediatek.so` | Camera provider implementation |

The vendor tree also needs the MediaTek `mtkcam` pipeline libraries, the lyriq sensor tuning/IdxMgr blobs for its camera modules, and the OEM feature libraries. Use the complete camera section in the device's `proprietary-files.txt`, not an incomplete hand-picked subset.

## SELinux integration dependencies

The policy overlay in this repository expects the standard Android HAL attributes and these device/vendor types to exist in the target policy version: `hal_imagetuner`, `hal_allocator_server`, `vendor_mot_prop`, `system_mot_camera_prop`, `camera2_extensions_prop`, `fwk_sensor_service`, and `persist_data_file`. Some attributes/types are provided by the common Android/MediaTek policy, while others are device-tree-specific. Check for duplicates before merging into a different vendor tree.

## Firmware baseline

Reference proprietary source: Motorola Edge 40 XT2303-2, RETBR, Android 15, `V1TLS35.73-60-3-14`. Camera blobs from another SKU or firmware build may have different signatures, package manifests, tuning profiles or HAL interfaces. Re-run the extraction and build validation for each source firmware.
