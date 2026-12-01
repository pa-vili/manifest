# Neoteric OS (`cnb`) Manifest for Xiaomi 11T Pro (`vili`)

This repository provides the local manifest and setup guide for building **Neoteric OS (`cnb`, Android 17)** for the **Xiaomi 11T Pro (`vili`)** based on Qualcomm Snapdragon 888 5G (`sm8350` / `lahaina`).

All device/vendor repositories are sourced from [**pa-vili**](https://github.com/pa-vili) and [**Neoteric-OS**](https://github.com/Neoteric-OS).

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

## Method 2: Manual Clone Setup

From the root of your synced Neoteric OS (`cnb`) source tree:

### 1. Remove conflicting CLO thermal / NXP projects
```bash
rm -rf vendor/qcom/opensource/thermal-hal
rm -rf vendor/nxp/opensource/halimpl
rm -rf vendor/nxp/opensource/hidlimpl
```

### 2. Clone HAL, Device, Kernel & Proprietary Trees
```bash
# NXP NFC HAL & HIDL (SN100X)
git clone https://github.com/pa-vili/android_vendor_nxp_opensource_halimpl.git -b vauxite-SN100X-legacy vendor/nxp/opensource/halimpl
git clone https://github.com/pa-vili/android_vendor_nxp_opensource_hidlimpl.git -b vauxite-SN100X-legacy vendor/nxp/opensource/hidlimpl

# SM8350 QCOM CAF Hardware HALs
git clone https://github.com/pa-vili/android_hardware_qcom_audio.git -b calcite-888 hardware/qcom-caf/sm8350/audio
mkdir -p vendor/qcom/opensource/audio-hal/primary-hal
ln -sfn ../../../../hardware/qcom-caf/sm8350/audio/configs vendor/qcom/opensource/audio-hal/primary-hal/configs
git clone https://github.com/pa-vili/android_hardware_qcom_display.git -b calcite-888 hardware/qcom-caf/sm8350/display
git clone https://github.com/pa-vili/android_hardware_qcom_gps.git -b calcite-legacy-component hardware/qcom-caf/sm8350/gps
git clone https://github.com/pa-vili/android_hardware_qcom_media.git -b calcite-888 hardware/qcom-caf/sm8350/media
git clone https://github.com/pa-vili/android_hardware_qcom_thermal.git -b calcite-legacy vendor/qcom/opensource/thermal-hal

# Xiaomi Hardware HAL
git clone https://github.com/Neoteric-OS/android_hardware_xiaomi.git -b cnb hardware/xiaomi

# Device, Kernel & Vendor Trees
git clone https://github.com/pa-vili/device_xiaomi_vili.git -b cnb device/xiaomi/vili
git clone https://github.com/pa-vili/device_xiaomi_sm8350-common.git -b cnb device/xiaomi/sm8350-common
git clone https://github.com/pa-vili/device_xiaomi_vili-kernel.git -b cnb device/xiaomi/vili-kernel
git clone https://github.com/pa-vili/proprietary_vendor_xiaomi_vili.git -b cnb vendor/xiaomi/vili
git clone https://github.com/pa-vili/proprietary_vendor_xiaomi_sm8350-common.git -b cnb vendor/xiaomi/sm8350-common
```

---

## Building the ROM

```bash
source build/envsetup.sh
lunch vili-cp2a-userdebug
m bacon -j$(nproc --all)
```
