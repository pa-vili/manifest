# Neoteric OS (`cnb`) Manifest for Xiaomi 11T Pro (`vili`)

This repository provides the local manifest and setup guide for building **Neoteric OS (`cnb`, Android 17)** for the **Xiaomi 11T Pro (`vili`)** with inline SM8350 kernel build and Qualcomm Snapdragon 888 5G (`sm8350` / `lahaina`) HALs.

All device, vendor, and SM8350 HAL repositories are sourced from [**pa-vili**](https://github.com/pa-vili) and [**Neoteric-OS**](https://github.com/Neoteric-OS).

---

## Method 1: Local Manifest (Recommended)

From the root directory of your Neoteric OS (`cnb`) build tree:

```bash
# 1. Create local manifests directory
mkdir -p .repo/local_manifests

# 2. Download vili local manifest
curl -o .repo/local_manifests/vili.xml https://raw.githubusercontent.com/pa-vili/manifest/cnb/vili.xml

# 3. Sync all repositories
repo sync -c -j$(nproc --all) --force-sync --no-clone-bundle --no-tags
```

---

## Alternative: Standalone Clone Script

If syncing or cloning trees manually outside `repo` (replaces conflicting CLO thermal/NXP trees automatically):

```bash
# Default clone (shallow for prebuilt kernel and vendor blobs)
curl -sL https://raw.githubusercontent.com/pa-vili/manifest/cnb/clone.sh | bash

# Full history clone for all repositories
curl -sL https://raw.githubusercontent.com/pa-vili/manifest/cnb/clone.sh | bash -s -- --full

# Shallow clone (--depth 1) for all repositories
curl -sL https://raw.githubusercontent.com/pa-vili/manifest/cnb/clone.sh | bash -s -- --shallow

# Sync / update all repositories
curl -sL https://raw.githubusercontent.com/pa-vili/manifest/cnb/update.sh | bash
```

---

## Method 2: Manual Clone Setup

From the root of your synced Neoteric OS (`cnb`) source tree:

### 1. Remove conflicting CLO thermal / NXP projects
```bash
rm -rf vendor/qcom/opensource/thermal-hal
rm -rf vendor/nxp/opensource/halimpl
rm -rf vendor/nxp/opensource/hidlimpl
```

### 2. Clone HAL, Unified Device, Kernel & Proprietary Trees
```bash
# NXP NFC HAL & HIDL (SN100X)
git clone https://github.com/pa-vili/android_vendor_nxp_opensource_halimpl.git -b vauxite-SN100X-legacy vendor/nxp/opensource/halimpl
git clone https://github.com/pa-vili/android_vendor_nxp_opensource_hidlimpl.git -b vauxite-SN100X-legacy vendor/nxp/opensource/hidlimpl

# SM8350 QCOM CAF Hardware HALs (Neoteric-OS based)
git clone https://github.com/pa-vili/android_hardware_qcom_audio.git -b cnb-8350 hardware/qcom-caf/sm8350/audio
git clone https://github.com/pa-vili/android_hardware_qcom_display.git -b cnb-8350 hardware/qcom-caf/sm8350/display
git clone https://github.com/pa-vili/android_hardware_qcom_gps.git -b calcite-legacy-component hardware/qcom-caf/sm8350/gps
git clone https://github.com/pa-vili/android_hardware_qcom_media.git -b cnb-8350 hardware/qcom-caf/sm8350/media
git clone https://github.com/pa-vili/android_hardware_qcom_thermal.git -b cnb vendor/qcom/opensource/thermal-hal

# Xiaomi Hardware HAL
git clone https://github.com/Neoteric-OS/android_hardware_xiaomi.git -b cnb hardware/xiaomi

# Device, Kernel Source & Vendor Trees
git clone https://github.com/pa-vili/device_xiaomi_sm8350-common.git -b cnb device/xiaomi/sm8350-common
git clone https://github.com/pa-vili/device_xiaomi_vili.git -b cnb device/xiaomi/vili
git clone --depth=1 https://github.com/pa-vili/kernel_xiaomi_sm8350.git -b calcite kernel/xiaomi/sm8350
git clone --depth=1 https://github.com/pa-vili/proprietary_vendor_xiaomi_sm8350-common.git -b cnb vendor/xiaomi/sm8350-common
git clone --depth=1 https://github.com/pa-vili/proprietary_vendor_xiaomi_vili.git -b cnb vendor/xiaomi/vili
```

---

## Building the ROM

```bash
source build/envsetup.sh
lunch vili-cp2a-userdebug
m bacon -j$(nproc --all)
```
