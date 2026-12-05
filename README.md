# Moto Camera 3 integration

A reusable integration layer for the stock Motorola Camera stack on the Motorola Edge 40 (`lyriq`, MT6893). It is intended to be consumed by AOSP-derived ROM trees (AOSP, LineageOS, Evolution X, and similar), rather than being tied to one ROM's product makefiles.

> **Device scope:** this repository is currently tailored to the Edge 40 XT2303-2 / `lyriq` vendor camera stack. It is not a generic drop-in for unrelated Motorola devices. Other devices need matching vendor HALs, sensor tuning, camera libraries, and policy.

## What is included

- Soong import definitions for Moto Camera, Camera AI, Moto Signature and Imager Tuning.
- Product makefile to install the required framework jars, permission XML, sysconfig XML and init scripts.
- SELinux rules for the Moto Camera app domain and Motorola Image Tuning AIDL/HIDL service.
- An ADB extraction script, a source-to-destination blob manifest and SHA-256 reference hashes.
- Device/vendor dependency notes and integration instructions.

## Private proprietary blob storage

This repository is private and stores the stock Motorola camera APKs, framework jars, and Image Tuning JNI library under [`proprietary/`](proprietary/) using Git LFS. The binaries were extracted from the XT2303-2 RETBR Android 15 baseline and verified against [`proprietary/SHA256SUMS`](proprietary/SHA256SUMS).

Install Git LFS before cloning so the build receives the actual binary files rather than LFS pointer files:

```bash
git lfs install
git clone https://github.com/Surge-xd/moto-camera3.git
cd moto-camera3
git lfs pull
```

To refresh the blobs from a compatible source phone, connect it with USB debugging enabled and run `./extract-files.sh`. The script extracts the files listed in [`proprietary-files.txt`](proprietary-files.txt) and verifies their SHA-256 values. Review any changes before committing.

The binaries remain proprietary Motorola software. Private repository access does not grant redistribution rights. Do not make this repository public, mirror the binaries, or redistribute them. Removing them from a later commit alone does not erase them from Git history.

## Add to an AOSP-derived build

Clone this repository into the device tree:

```bash
git clone https://github.com/Surge-xd/moto-camera3.git device/motorola/lyriq/moto-camera3
cd device/motorola/lyriq/moto-camera3
git lfs pull
# Optional: refresh the checked-in blobs from your own source device
./extract-files.sh
```

In the device product makefile (for example `lineage_lyriq.mk`), add:

```make
$(call inherit-product, device/motorola/lyriq/moto-camera3/product.mk)
```

In `BoardConfig.mk`, add the policy directories:

```make
SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS += device/motorola/lyriq/moto-camera3/sepolicy/private
SYSTEM_EXT_PUBLIC_SEPOLICY_DIRS += device/motorola/lyriq/moto-camera3/sepolicy/public
BOARD_VENDOR_SEPOLICY_DIRS += device/motorola/lyriq/moto-camera3/sepolicy/vendor
```

If the device tree already contains any of the same Moto Camera/Image Tuning policy declarations or context mappings, consolidate them rather than compiling duplicate type declarations or duplicate service labels.

Then build your ROM normally. The repo does not require Evolution X-specific product variables.

## Required vendor tree

This integration expects the matching Motorola Edge 40 vendor tree, including MediaTek camera HAL, the Motorola Image Tuning AIDL service, camera provider implementation, sensor tuning and camera feature libraries. For the maintained lyriq vendor extraction, see:

- <https://github.com/Surge-xd/proprietary_vendor_motorola_lyriq>
- `device/motorola/lyriq/proprietary-files.txt` in the lyriq device tree, especially its Camera section.

The most important Image Tuning service files include:

- `vendor/bin/hw/motorola.hardware.camera.imgtuner.aidl-service`
- `vendor/etc/init/motorola.hardware.camera.imgtuner.aidl-service.rc`
- `vendor/etc/vintf/manifest/motorola.hardware.camera.imgtuner.aidl.xml`
- `vendor/lib64/motorola.hardware.camera.imgtuner.aidl-V1-ndk.so`

The HAL and sensor-specific camera blobs must match the device's firmware. This repo deliberately does not duplicate the vendor tree.

## Integration status

Verified on an Evolution X Android 17 build for `lyriq`:

- Moto Camera launches and takes normal photos.
- Rear-camera FHD 30 fps video recording starts, stops and saves an MP4.
- The app needs narrowly scoped SELinux service lookup permissions for CameraService, MediaRecorder, AudioPolicy/AudioFlinger and MediaExtractor.
- Slow Motion / high-frame-rate capture is **not verified as working**. Current tests show MediaTek ISP/3A buffer and IRQ timeouts during HFR recording. This is a vendor camera-pipeline issue and is not fixed by the integration rules in this repository.

Other AOSP-derived ROMs and Android branches still need their own build validation.

## Notes

- OEM-signed APKs must remain presigned; do not re-sign them.
- `moto-settings` is an optional shared-library dependency of the camera app. In the reference build it is supplied by the separate Motorola Settings/Dolby integration; this repo does not duplicate that integration.
- Do not disable SELinux or grant broad privileged-app permissions to make the camera work.

## Repo manifest users

For repo-managed source trees, copy local_manifests/moto-camera3.xml into the source tree's .repo/local_manifests/ directory, then run repo sync. This manifest fetches only the camera integration repository; the matching lyriq device and proprietary vendor projects must be present separately.

The lyriq vendor tree also needs the small Image Tuning AIDL init-interface correction documented in [`docs/vendor-dependencies.md`](docs/vendor-dependencies.md). Apply it with `./apply-vendor-patches.sh /path/to/vendor/motorola/lyriq`. The patch changes only the Image Tuning service interface declaration.
