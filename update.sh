#!/usr/bin/env bash
set -e

# Update and reset all Xiaomi 11T Pro (vili) repositories to latest origin

REPOS=(
    "vendor/nxp/opensource/halimpl:vauxite-SN100X-legacy"
    "vendor/nxp/opensource/hidlimpl:vauxite-SN100X-legacy"
    "hardware/qcom-caf/sm8350/audio:cnb-8350"
    "hardware/qcom-caf/sm8350/display:cnb-8350"
    "hardware/qcom-caf/sm8350/gps:calcite-legacy-component"
    "hardware/qcom-caf/sm8350/media:cnb-8350"
    "vendor/qcom/opensource/thermal-hal:cnb"
    "hardware/xiaomi:cnb"
    "device/xiaomi/sm8350-common:cnb"
    "device/xiaomi/vili:cnb"
    "kernel/xiaomi/sm8350:calcite"
    "vendor/xiaomi/sm8350-common:cnb"
    "vendor/xiaomi/vili:cnb"
)

echo "=========================================================="
echo " Updating all vili repositories from origin..."
echo "=========================================================="

for item in "${REPOS[@]}"; do
    IFS=":" read -r DEST BRANCH <<< "$item"
    if [ -d "$DEST/.git" ]; then
        REMOTE="origin"
        if ! git -C "$DEST" remote get-url origin >/dev/null 2>&1; then
            REMOTE="$(git -C "$DEST" remote | head -n 1)"
        fi
        echo "Updating $DEST ($REMOTE/$BRANCH)..."
        git -C "$DEST" fetch "$REMOTE" "$BRANCH"
        git -C "$DEST" checkout -B "$BRANCH" FETCH_HEAD
        git -C "$DEST" reset --hard FETCH_HEAD
    else
        echo "Warning: $DEST does not exist."
    fi
done

echo ""
echo "All repositories updated and synced to latest origin!"
