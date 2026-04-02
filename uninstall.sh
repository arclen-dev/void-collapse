#!/usr/bin/env bash
# ============================================================
#  VOID COLLAPSE — Uninstaller
# ============================================================

set -e

THEME_NAME="void-collapse"
THEME_DIR="/usr/share/plymouth/themes/${THEME_NAME}"
FALLBACK="bgrt"

if [[ $EUID -ne 0 ]]; then
    echo "[ERROR] Run as root: sudo ./uninstall.sh"
    exit 1
fi

echo "Reverting to fallback theme: ${FALLBACK} ..."
plymouth-set-default-theme "${FALLBACK}"

echo "Removing theme directory ..."
rm -rf "${THEME_DIR}"

echo "Rebuilding initramfs ..."
mkinitcpio -P

echo "Done. Reboot to confirm."
