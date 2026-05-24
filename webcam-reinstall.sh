#!/bin/bash
set -e

CURRENT_KERNEL="$(uname -r)"
MODULE_PATH="/lib/modules/${CURRENT_KERNEL}/updates/facetimehd.ko"

if [ -f "$MODULE_PATH" ]; then
    echo "facetimehd module already built for kernel ${CURRENT_KERNEL}, skipping rebuild."
    if ! lsmod | grep -q facetimehd; then
        sudo modprobe facetimehd
        echo "Module loaded."
    fi
    exit 0
fi

echo "Building facetimehd for kernel ${CURRENT_KERNEL}..."

sudo apt-get install -y xz-utils curl cpio make git kmod libssl-dev checkinstall linux-headers-$(uname -r)

WORKDIR=$(mktemp -d)
trap "rm -rf '$WORKDIR'" EXIT

git clone --depth 1 https://github.com/patjak/facetimehd-firmware.git "$WORKDIR/facetimehd-firmware"
make -C "$WORKDIR/facetimehd-firmware"
sudo make -C "$WORKDIR/facetimehd-firmware" install

git clone --depth 1 https://github.com/patjak/bcwc_pcie.git "$WORKDIR/bcwc_pcie"
make -C "$WORKDIR/bcwc_pcie"
sudo make -C "$WORKDIR/bcwc_pcie" install
sudo depmod

sudo modprobe facetimehd
echo "facetimehd installed and loaded for kernel ${CURRENT_KERNEL}."
