# SELinux integration details

The policy is split between system_ext (the Moto apps and their seinfo/domain) and vendor (the Motorola Image Tuning HAL and MediaTek camera HAL).

## system_ext policy

Add the repository's sepolicy/private and sepolicy/public directories to SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS and SYSTEM_EXT_PUBLIC_SEPOLICY_DIRS in BoardConfig.mk.

- private/mac_permissions.xml maps the Motorola-signed Camera, Camera AI and Imager Tuning packages to the dedicated moto_camera seinfo. The signing certificate is the public X.509 certificate extracted from the stock app signer.
- private/seapp_contexts maps those exact package names to moto_camera_app.
- public/attributes defines the Image Tuning HAL client/server attributes.
- public/moto_camera_app.te defines the coredomain app type and its Image Tuning HAL client relationship.
- private/moto_camera_app.te grants only the service lookups observed to be required by the camera app: app API, CameraService, radio/subscription, MediaRecorder (media.player), AudioPolicy/AudioFlinger, and MediaExtractor. It also grants access to the audio configuration property.

The domain is shared by the three exact OEM-signed packages listed in seapp_contexts; do not use a broad platform seinfo rule.

## vendor policy

Add sepolicy/vendor to BOARD_VENDOR_SEPOLICY_DIRS.

The vendor snippets cover:

- AIDL and legacy HIDL Image Tuning service labels and domains.
- /data/vendor/misc/imager, its metadata directory, /data/vendor/camera and persistent camera tuning data labels.
- MediaTek camera HAL access to imager data and SensorService IPC used by camera sensor/gyro features.
- The vendor.mot_ota_tuning.valid property context.

The vendor policy references platform/common types and vendor types from the matching lyriq tree. Review docs/vendor-dependencies.md when porting to another device or Android branch.

## Avoid duplicate declarations

Some current lyriq device-tree policy files already contain these rules as inline blocks. When migrating to this repository as a separate policy directory, remove or consolidate the matching inline definitions from the original files first. In particular, do not define the following twice:

- hal_imagetuner_aidl_service and hal_imagetuner_hwservice
- vendor_imager_data_file, vendor_imager_metadata_file, vendor_camera_data_file, vendor_persist_camera_file
- vendor_mot_camera_prop
- The Image Tuning file_contexts, service_contexts, hwservice_contexts and property_contexts entries

Do not enable permissive mode or grant priv_app broad camera/HAL access as a substitute for these narrowly scoped rules.
