#!/usr/bin/env bash
set -e

# Xiaomi 11T Pro (vili / sm8350) Dependencies Clone Script for Neoteric OS (cnb)
# Branch: cnb | Primary Organization: https://github.com/pa-vili

DEPTH_ARG=""
DEFAULT_SHALLOW_DEPTH="--depth 1"

if [ "$1" == "--depth" ] && [ -n "$2" ]; then
    DEPTH_ARG="--depth $2"
    DEFAULT_SHALLOW_DEPTH="--depth $2"
elif [ "$1" == "--full" ]; then
    DEPTH_ARG=""
    DEFAULT_SHALLOW_DEPTH=""
elif [ "$1" == "--shallow" ]; then
    DEPTH_ARG="--depth 1"
    DEFAULT_SHALLOW_DEPTH="--depth 1"
fi

# Format: ORG:REPO:DEST:BRANCH
REPOS=(
    # NXP NFC HAL & HIDL (SN100X)
    "pa-vili:android_vendor_nxp_opensource_halimpl:vendor/nxp/opensource/halimpl:vauxite-SN100X-legacy"
    "pa-vili:android_vendor_nxp_opensource_hidlimpl:vendor/nxp/opensource/hidlimpl:vauxite-SN100X-legacy"

    # SM8350 QCOM CAF Hardware HALs (Neoteric-OS based)
    "pa-vili:android_hardware_qcom_audio:hardware/qcom-caf/sm8350/audio:cnb-8350"
    "pa-vili:android_hardware_qcom_display:hardware/qcom-caf/sm8350/display:cnb-8350"
    "pa-vili:android_hardware_qcom_gps:hardware/qcom-caf/sm8350/gps:calcite-legacy-component"
    "pa-vili:android_hardware_qcom_media:hardware/qcom-caf/sm8350/media:cnb-8350"
    "pa-vili:android_hardware_qcom_thermal:vendor/qcom/opensource/thermal-hal:cnb"

    # Xiaomi Hardware HAL
    "Neoteric-OS:android_hardware_xiaomi:hardware/xiaomi:cnb"

    # Device, Kernel Source & Proprietary Vendor Trees
    "pa-vili:device_xiaomi_sm8350-common:device/xiaomi/sm8350-common:cnb"
    "pa-vili:device_xiaomi_vili:device/xiaomi/vili:cnb"
    "pa-vili:kernel_xiaomi_sm8350:kernel/xiaomi/sm8350:calcite"
    "pa-vili:proprietary_vendor_xiaomi_sm8350-common:vendor/xiaomi/sm8350-common:cnb"
    "pa-vili:proprietary_vendor_xiaomi_vili:vendor/xiaomi/vili:cnb"
)

echo "=========================================================="
echo " Cloning Xiaomi 11T Pro (vili) trees for Neoteric OS (cnb)..."
echo "=========================================================="

for item in "${REPOS[@]}"; do
    IFS=":" read -r ORG NAME DEST BRANCH <<< "$item"
    REPO_URL="https://github.com/$ORG/$NAME.git"

    REPO_DEPTH="$DEPTH_ARG"
    if [ -z "$REPO_DEPTH" ] && [ "$1" != "--full" ]; then
        if [[ "$DEST" == vendor/xiaomi/* || "$DEST" == *kernel* ]]; then
            REPO_DEPTH="$DEFAULT_SHALLOW_DEPTH"
        fi
    fi

    if [ -d "$DEST/.git" ]; then
        if git -C "$DEST" remote -v 2>/dev/null | grep -qE "$ORG/$NAME(\.git)?[[:space:]]"; then
            echo " [SKIP] $DEST already exists ($ORG/$NAME)."
            continue
        else
            CURRENT_REMOTE="$(git -C "$DEST" remote -v 2>/dev/null | awk 'NR==1{print $2}')"
            echo " [REPLACE] $DEST points to ${CURRENT_REMOTE:-unknown}; replacing with $ORG/$NAME ($BRANCH)..."
            rm -rf "$DEST"
        fi
    elif [ -d "$DEST" ]; then
        echo " [REPLACE] $DEST exists without .git; replacing with $ORG/$NAME ($BRANCH)..."
        rm -rf "$DEST"
    fi

    echo " [CLONE] $ORG/$NAME ($BRANCH) -> $DEST ${REPO_DEPTH:-(full)}"
    mkdir -p "$(dirname "$DEST")"
    git clone --progress -b "$BRANCH" --single-branch $REPO_DEPTH "$REPO_URL" "$DEST"
done

echo ""
echo "All repositories cloned successfully for Neoteric OS (vili)!"
