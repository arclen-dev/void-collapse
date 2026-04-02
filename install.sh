#!/usr/bin/env bash
# ============================================================
#  VOID COLLAPSE — Plymouth Theme Installer
#  For Arch Linux with plymouth or plymouth-git from AUR
# ============================================================

set -e

THEME_NAME="void-collapse"
THEME_DIR="/usr/share/plymouth/themes/${THEME_NAME}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# ── Colours ─────────────────────────────────────────────────
RED='\033[0;31m'
GRN='\033[0;32m'
CYN='\033[0;36m'
BLD='\033[1m'
RST='\033[0m'

echo -e "${CYN}${BLD}"
echo "  ██╗   ██╗ ██████╗ ██╗██████╗      ██████╗ ██████╗ ██╗     ██╗      █████╗ ██████╗ ███████╗███████╗"
echo "  ██║   ██║██╔═══██╗██║██╔══██╗    ██╔════╝██╔═══██╗██║     ██║     ██╔══██╗██╔══██╗██╔════╝██╔════╝"
echo "  ██║   ██║██║   ██║██║██║  ██║    ██║     ██║   ██║██║     ██║     ███████║██████╔╝███████╗█████╗  "
echo "  ╚██╗ ██╔╝██║   ██║██║██║  ██║    ██║     ██║   ██║██║     ██║     ██╔══██║██╔═══╝ ╚════██║██╔══╝  "
echo "   ╚████╔╝ ╚██████╔╝██║██████╔╝    ╚██████╗╚██████╔╝███████╗███████╗██║  ██║██║     ███████║███████╗"
echo "    ╚═══╝   ╚═════╝ ╚═╝╚═════╝      ╚═════╝ ╚═════╝ ╚══════╝╚══════╝╚═╝  ╚═╝╚═╝     ╚══════╝╚══════╝"
echo -e "${RST}"
echo -e "  ${BLD}Plymouth Boot Theme — by arclen${RST}"
echo

# ── Root check ──────────────────────────────────────────────
if [[ $EUID -ne 0 ]]; then
    echo -e "${RED}[ERROR]${RST} Run this script as root (sudo ./install.sh)"
    exit 1
fi

# ── Plymouth check ──────────────────────────────────────────
if ! command -v plymouth-set-default-theme &>/dev/null; then
    echo -e "${RED}[ERROR]${RST} plymouth is not installed."
    echo "  Install it: yay -S plymouth"
    exit 1
fi

echo -e "${CYN}[1/4]${RST} Copying theme files to ${THEME_DIR} ..."
mkdir -p "${THEME_DIR}"
cp -r "${SCRIPT_DIR}"/* "${THEME_DIR}/"
echo -e "${GRN}      Done.${RST}"

echo -e "${CYN}[2/4]${RST} Setting ${THEME_NAME} as default Plymouth theme ..."
plymouth-set-default-theme "${THEME_NAME}"
echo -e "${GRN}      Done.${RST}"

echo -e "${CYN}[3/4]${RST} Rebuilding initramfs (mkinitcpio) ..."
mkinitcpio -P
echo -e "${GRN}      Done.${RST}"

echo -e "${CYN}[4/4]${RST} Verifying theme is set ..."
CURRENT=$(plymouth-set-default-theme)
if [[ "${CURRENT}" == "${THEME_NAME}" ]]; then
    echo -e "${GRN}      Active theme: ${CURRENT}${RST}"
else
    echo -e "${RED}      Warning: active theme is '${CURRENT}', expected '${THEME_NAME}'${RST}"
fi

echo
echo -e "${BLD}${GRN}  ✓ VOID COLLAPSE installed.${RST}"
echo -e "  Reboot to see it in action."
echo
echo -e "  ${CYN}To test without rebooting (requires plymouth-x11):${RST}"
echo -e "  sudo plymouthd --no-daemon --debug ; sudo plymouth --show-splash ; sleep 5 ; sudo plymouth --quit"
echo
