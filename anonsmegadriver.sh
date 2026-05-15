#!/usr/bin/env bash
# =============================================================================
#
#   █████╗ ███╗   ██╗ ██████╗ ███╗   ██╗███████╗
#  ██╔══██╗████╗  ██║██╔═══██╗████╗  ██║██╔════╝
#  ███████║██╔██╗ ██║██║   ██║██╔██╗ ██║███████╗
#  ██╔══██║██║╚██╗██║██║   ██║██║╚██╗██║╚════██║
#  ██║  ██║██║ ╚████║╚██████╔╝██║ ╚████║███████║
#  ╚═╝  ╚═╝╚═╝  ╚═══╝ ╚═════╝ ╚═╝  ╚═══╝╚══════╝
#
#  ███╗   ███╗███████╗ ██████╗  █████╗
#  ████╗ ████║██╔════╝██╔════╝ ██╔══██╗
#  ██╔████╔██║█████╗  ██║  ███╗███████║
#  ██║╚██╔╝██║██╔══╝  ██║   ██║██╔══██║
#  ██║ ╚═╝ ██║███████╗╚██████╔╝██║  ██║
#  ╚═╝     ╚═╝╚══════╝ ╚═════╝ ╚═╝  ╚═╝
#
#  ██████╗ ██████╗ ██╗██╗   ██╗███████╗██████╗
#  ██╔══██╗██╔══██╗██║██║   ██║██╔════╝██╔══██╗
#  ██║  ██║██████╔╝██║██║   ██║█████╗  ██████╔╝
#  ██║  ██║██╔══██╗██║╚██╗ ██╔╝██╔══╝  ██╔══██╗
#  ██████╔╝██║  ██║██║ ╚████╔╝ ███████╗██║  ██║
#  ╚═════╝ ╚═╝  ╚═╝╚═╝  ╚═══╝  ╚══════╝╚═╝  ╚═╝
#
#         c0d3d By @non G00nz
#
#    802.11 Wireless Mega Driver Installer
#    Supports: a/b/g/n/ac/ax/be Standards
#    Chipsets: Realtek | Atheros | Intel |
#              Broadcom | Ralink | MediaTek |
#              Intersil | Marvell | ZyDAS |
#              Conexant | Atmel | TI ACX
# =============================================================================

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
WHITE='\033[1;37m'
BOLD='\033[1m'
NC='\033[0m' # No Color

# =============================================================================
# UTILITY FUNCTIONS
# =============================================================================

banner() {
    clear
    echo -e "${RED}"
    echo "  █████╗ ███╗   ██╗ ██████╗ ███╗   ██╗███████╗"
    echo " ██╔══██╗████╗  ██║██╔═══██╗████╗  ██║██╔════╝"
    echo " ███████║██╔██╗ ██║██║   ██║██╔██╗ ██║███████╗"
    echo " ██╔══██║██║╚██╗██║██║   ██║██║╚██╗██║╚════██║"
    echo " ██║  ██║██║ ╚████║╚██████╔╝██║ ╚████║███████║"
    echo " ╚═╝  ╚═╝╚═╝  ╚═══╝ ╚═════╝ ╚═╝  ╚═══╝╚══════╝"
    echo -e "${YELLOW}"
    echo " ███╗   ███╗███████╗ ██████╗  █████╗ "
    echo " ████╗ ████║██╔════╝██╔════╝ ██╔══██╗"
    echo " ██╔████╔██║█████╗  ██║  ███╗███████║"
    echo " ██║╚██╔╝██║██╔══╝  ██║   ██║██╔══██║"
    echo " ██║ ╚═╝ ██║███████╗╚██████╔╝██║  ██║"
    echo " ╚═╝     ╚═╝╚══════╝ ╚═════╝ ╚═╝  ╚═╝"
    echo -e "${CYAN}"
    echo " ██████╗ ██████╗ ██╗██╗   ██╗███████╗██████╗ "
    echo " ██╔══██╗██╔══██╗██║██║   ██║██╔════╝██╔══██╗"
    echo " ██║  ██║██████╔╝██║██║   ██║█████╗  ██████╔╝"
    echo " ██║  ██║██╔══██╗██║╚██╗ ██╔╝██╔══╝  ██╔══██╗"
    echo " ██████╔╝██║  ██║██║ ╚████╔╝ ███████╗██║  ██║"
    echo " ╚═════╝ ╚═╝  ╚═╝╚═╝  ╚═══╝  ╚══════╝╚═╝  ╚═╝"
    echo -e "${WHITE}"
    echo "          c0d3d By @non G00nz"
    echo "   ─────────────────────────────────────"
    echo "    802.11 a/b/g/n/ac/ax/be Mega Driver"
    echo "          Wireless Card Installer"
    echo -e "   ─────────────────────────────────────${NC}"
    echo ""
}

log_info()    { echo -e "${GREEN}[*]${NC} $1"; }
log_warn()    { echo -e "${YELLOW}[!]${NC} $1"; }
log_error()   { echo -e "${RED}[✗]${NC} $1"; }
log_success() { echo -e "${GREEN}[✓]${NC} $1"; }
log_section() { echo -e "\n${PURPLE}${BOLD}══════════════════════════════════════${NC}"; echo -e "${PURPLE}${BOLD}  $1${NC}"; echo -e "${PURPLE}${BOLD}══════════════════════════════════════${NC}\n"; }

require_root() {
    if [[ $EUID -ne 0 ]]; then
        log_error "This script must be run as root. Use: sudo $0"
        exit 1
    fi
}

detect_pkg_manager() {
    if command -v apt-get &>/dev/null; then
        PKG_MGR="apt"
        PKG_INSTALL="apt-get install -y"
        PKG_UPDATE="apt-get update"
    elif command -v dnf &>/dev/null; then
        PKG_MGR="dnf"
        PKG_INSTALL="dnf install -y"
        PKG_UPDATE="dnf check-update"
    elif command -v pacman &>/dev/null; then
        PKG_MGR="pacman"
        PKG_INSTALL="pacman -S --noconfirm"
        PKG_UPDATE="pacman -Sy"
    elif command -v zypper &>/dev/null; then
        PKG_MGR="zypper"
        PKG_INSTALL="zypper install -y"
        PKG_UPDATE="zypper refresh"
    else
        log_error "Unsupported package manager. Install manually."
        exit 1
    fi
    log_info "Detected package manager: ${CYAN}${PKG_MGR}${NC}"
}

update_repos() {
    log_info "Updating package repositories..."
    $PKG_UPDATE &>/dev/null
    log_success "Repositories updated."
}

install_deps() {
    log_info "Installing build dependencies..."
    DEPS="build-essential dkms git linux-headers-$(uname -r) wget curl"
    if [[ "$PKG_MGR" == "pacman" ]]; then
        DEPS="base-devel dkms git linux-headers wget curl"
    elif [[ "$PKG_MGR" == "dnf" ]]; then
        DEPS="gcc make dkms git kernel-devel wget curl"
    fi
    $PKG_INSTALL $DEPS &>/dev/null
    log_success "Build dependencies installed."
}

pause_prompt() {
    echo ""
    read -rp "$(echo -e "${YELLOW}Press [Enter] to return to menu...${NC}")"
}

# =============================================================================
# DETECT CURRENT WIRELESS HARDWARE
# =============================================================================

detect_hardware() {
    log_section "Detecting Wireless Hardware"

    echo -e "${CYAN}--- PCI Wireless Devices ---${NC}"
    if command -v lspci &>/dev/null; then
        lspci | grep -i "network\|wireless\|wifi\|802.11" || echo "  None found via lspci."
    else
        log_warn "lspci not found. Install pciutils."
    fi

    echo ""
    echo -e "${CYAN}--- USB Wireless Devices ---${NC}"
    if command -v lsusb &>/dev/null; then
        lsusb | grep -i "wireless\|wifi\|802.11\|wlan\|realtek\|atheros\|ralink\|mediatek\|broadcom\|intel\|tp-link\|edimax\|alfa\|netgear" || echo "  None found via lsusb."
    else
        log_warn "lsusb not found. Install usbutils."
    fi

    echo ""
    echo -e "${CYAN}--- Loaded Wireless Kernel Modules ---${NC}"
    lsmod | grep -iE "mac80211|cfg80211|iwl|ath|rtl|brcm|rt2|mt76|b43|p54|wl|zd|carl9170|r8|88|8192|8812|8821|8188|ipw|hermes|orinoco" || echo "  No wireless modules currently loaded."

    echo ""
    echo -e "${CYAN}--- Wireless Interfaces ---${NC}"
    if command -v iw &>/dev/null; then
        iw dev || echo "  No wireless interfaces found."
    else
        ip link show | grep -i wl || echo "  No wireless interfaces detected."
    fi
    pause_prompt
}

# =============================================================================
# SECTION 1: REALTEK DRIVERS
# =============================================================================

install_realtek_all() {
    log_section "REALTEK - All 802.11 Drivers"

    echo -e "${WHITE}Devices Covered:${NC}"
    echo "  RTL8187 / RTL8187B     — 802.11b/g USB (in-kernel: rtl8187)"
    echo "  RTL8192CU/E            — 802.11n USB (in-kernel: rtl8192cu)"
    echo "  RTL8188CE/CU/EE/EU/SU  — 802.11n (in-kernel: rtl8192ce/rtl8188ee)"
    echo "  RTL8192DE/SE           — 802.11n (in-kernel: rtl8192de/rtl8192se)"
    echo "  RTL8723BE/DE/AU        — 802.11n PCIe/USB (in-kernel: rtl8723be/rtw88_8723de)"
    echo "  RTL8812AE/AU           — 802.11ac PCIe/USB (rtl8812ae / rtw88 / dkms)"
    echo "  RTL8821AE/CE/CU        — 802.11ac (rtl8821ae / rtw88_8821c)"
    echo "  RTL8822BE/CE/BU/CU     — 802.11ac PCIe/USB (rtw88_8822be/ce)"
    echo "  RTL8852AE/BE/CE        — 802.11ax Wi-Fi 6 (rtw89)"
    echo "  RTL8192EU              — 802.11n USB (DKMS from source)"
    echo "  RTL8814AU              — 802.11ac USB (DKMS from source)"
    echo "  RTL8812BU/8822BU       — 802.11ac USB (DKMS from source)"
    echo ""

    echo -e "${YELLOW}Choose Realtek Driver:${NC}"
    echo "  1)  rtl8187        - RTL8187/8187B (802.11b/g USB)"
    echo "  2)  rtl8192cu      - RTL8192CU/8188CUS (802.11n USB)"
    echo "  3)  rtl8192ce      - RTL8192CE (802.11n PCIe)"
    echo "  4)  rtl8192se      - RTL8192SE (802.11n PCIe)"
    echo "  5)  rtl8192de      - RTL8192DE (802.11n PCIe)"
    echo "  6)  rtl8188ee      - RTL8188EE (802.11n PCIe)"
    echo "  7)  rtl8723be      - RTL8723BE (802.11n PCIe)"
    echo "  8)  rtw88_8723de   - RTL8723DE (802.11n PCIe, rtw88)"
    echo "  9)  rtl8812ae      - RTL8812AE (802.11ac PCIe)"
    echo "  10) rtl8821ae      - RTL8821AE (802.11ac PCIe)"
    echo "  11) rtw88_8822be   - RTL8822BE (802.11ac PCIe, rtw88)"
    echo "  12) rtw88_8822ce   - RTL8822CE (802.11ac PCIe, rtw88)"
    echo "  13) rtw88_8821ce   - RTL8821CE (802.11ac PCIe, rtw88)"
    echo "  14) rtw89          - RTL8852AE/BE (802.11ax Wi-Fi 6, DKMS)"
    echo "  15) rtl8192eu      - RTL8192EU (802.11n USB, DKMS from GitHub)"
    echo "  16) rtl8812au      - RTL8812AU (802.11ac USB, DKMS from GitHub)"
    echo "  17) rtl8814au      - RTL8814AU (802.11ac USB, DKMS from GitHub)"
    echo "  18) rtl88x2bu      - RTL8812BU/8822BU (802.11ac USB, DKMS)"
    echo "  19) Install ALL in-kernel Realtek drivers"
    echo "  20) Back to Main Menu"
    echo ""
    read -rp "$(echo -e "${CYAN}Select option: ${NC}")" choice

    case "$choice" in
        1)  log_info "Loading rtl8187 (in-kernel)..."
            modprobe rtl8187 && log_success "rtl8187 loaded." || log_warn "Module may already be loaded or unavailable." ;;
        2)  log_info "Loading rtl8192cu..."
            modprobe rtl8192cu && log_success "rtl8192cu loaded." || log_warn "Module unavailable." ;;
        3)  log_info "Loading rtl8192ce..."
            modprobe rtl8192ce && log_success "rtl8192ce loaded." ;;
        4)  log_info "Loading rtl8192se..."
            modprobe rtl8192se && log_success "rtl8192se loaded." ;;
        5)  log_info "Loading rtl8192de..."
            modprobe rtl8192de && log_success "rtl8192de loaded." ;;
        6)  log_info "Loading rtl8188ee..."
            modprobe rtl8188ee && log_success "rtl8188ee loaded." ;;
        7)  log_info "Loading rtl8723be..."
            modprobe rtl8723be && log_success "rtl8723be loaded." ;;
        8)  log_info "Loading rtw88_8723de..."
            modprobe rtw88_8723de && log_success "rtw88_8723de loaded." ;;
        9)  log_info "Loading rtl8812ae..."
            modprobe rtl8812ae && log_success "rtl8812ae loaded." ;;
        10) log_info "Loading rtl8821ae..."
            modprobe rtl8821ae && log_success "rtl8821ae loaded." ;;
        11) log_info "Loading rtw88_8822be..."
            modprobe rtw88_8822be && log_success "rtw88_8822be loaded." ;;
        12) log_info "Loading rtw88_8822ce..."
            modprobe rtw88_8822ce && log_success "rtw88_8822ce loaded." ;;
        13) log_info "Loading rtw88_8821ce..."
            modprobe rtw88_8821ce && log_success "rtw88_8821ce loaded." ;;
        14) install_rtw89 ;;
        15) install_rtl8192eu ;;
        16) install_rtl8812au ;;
        17) install_rtl8814au ;;
        18) install_rtl88x2bu ;;
        19) install_realtek_in_kernel_all ;;
        20) return ;;
        *)  log_warn "Invalid option." ;;
    esac
    pause_prompt
}

install_rtw89() {
    log_info "Installing rtw89 (Wi-Fi 6 RTL8852AE/BE/CE) via DKMS..."
    if [[ "$PKG_MGR" == "apt" ]]; then
        $PKG_INSTALL rtw89-dkms 2>/dev/null || {
            log_warn "rtw89-dkms not in repo, building from source..."
            git clone https://github.com/lwfinger/rtw89.git /tmp/rtw89 && \
            cd /tmp/rtw89 && make && make install && modprobe rtw89_8852ae && \
            log_success "rtw89 installed from source."
        }
    else
        git clone https://github.com/lwfinger/rtw89.git /tmp/rtw89 && \
        cd /tmp/rtw89 && make && make install && modprobe rtw89_8852ae && \
        log_success "rtw89 installed."
    fi
}

install_rtl8192eu() {
    log_info "Installing RTL8192EU (802.11n USB) from GitHub..."
    git clone https://github.com/clnhub/rtl8192eu-linux.git /tmp/rtl8192eu
    cd /tmp/rtl8192eu && ./install_wifi.sh
    log_success "RTL8192EU driver installed."
}

install_rtl8812au() {
    log_info "Installing RTL8812AU (802.11ac USB) DKMS driver..."
    if [[ "$PKG_MGR" == "apt" ]]; then
        $PKG_INSTALL realtek-rtl88xxau-dkms 2>/dev/null || {
            log_warn "Trying GitHub source..."
            git clone https://github.com/aircrack-ng/rtl8812au.git /tmp/rtl8812au
            cd /tmp/rtl8812au && make dkms_install
        }
    else
        git clone https://github.com/aircrack-ng/rtl8812au.git /tmp/rtl8812au
        cd /tmp/rtl8812au && make dkms_install
    fi
    log_success "RTL8812AU driver installed."
}

install_rtl8814au() {
    log_info "Installing RTL8814AU (802.11ac USB) from GitHub..."
    git clone https://github.com/morrownr/8814au.git /tmp/rtl8814au
    cd /tmp/rtl8814au && ./install-driver.sh
    log_success "RTL8814AU driver installed."
}

install_rtl88x2bu() {
    log_info "Installing RTL8812BU/8822BU (802.11ac USB) from GitHub..."
    git clone https://github.com/morrownr/88x2bu-20210702.git /tmp/rtl88x2bu
    cd /tmp/rtl88x2bu && ./install-driver.sh
    log_success "RTL88x2BU driver installed."
}

install_realtek_in_kernel_all() {
    log_info "Loading all in-kernel Realtek modules..."
    REALTEK_MODULES=(
        rtl8187 rtl8192cu rtl8192ce rtl8192se rtl8192de
        rtl8188ee rtl8723be rtl8821ae rtl8812ae
        rtw88_8822be rtw88_8822ce rtw88_8821ce
        rtw88_8723de rtw88_8822bu rtw88_8821cu
    )
    for mod in "${REALTEK_MODULES[@]}"; do
        modprobe "$mod" 2>/dev/null && log_success "$mod loaded" || log_warn "$mod not available"
    done
}

# =============================================================================
# SECTION 2: ATHEROS / QUALCOMM DRIVERS
# =============================================================================

install_atheros_all() {
    log_section "ATHEROS / QUALCOMM - All 802.11 Drivers"

    echo -e "${WHITE}Devices Covered:${NC}"
    echo "  AR5001/AR5210          — 802.11a (ath5k)"
    echo "  AR5211/AR5212/AR5213   — 802.11a/b/g (ath5k)"
    echo "  AR2413/AR2414/AR5005G  — 802.11b/g (ath5k)"
    echo "  AR9280/AR9285/AR9287   — 802.11n (ath9k)"
    echo "  AR9380/AR9382/AR9462   — 802.11n (ath9k)"
    echo "  AR9271/AR7010          — 802.11n USB (ath9k_htc)"
    echo "  AR9170 (ZD1221)        — 802.11n USB (carl9170)"
    echo "  QCA9565/QCA9377        — 802.11n/ac (ath9k/ath10k)"
    echo "  QCA9880/QCA9882/QCA9887— 802.11ac (ath10k)"
    echo "  QCA6174/QCA9377/QCA9980— 802.11ac (ath10k_pci)"
    echo "  QCA6390/QCN9074        — 802.11ax Wi-Fi 6 (ath11k)"
    echo "  QCN9000/QCN9224        — Wi-Fi 7 802.11be (ath12k)"
    echo ""

    echo -e "${YELLOW}Choose Atheros/Qualcomm Driver:${NC}"
    echo "  1)  ath5k      - AR5210/5211/5212/AR2413 (802.11a/b/g)"
    echo "  2)  ath9k      - AR928x/938x/AR9462/QCA9565 (802.11n)"
    echo "  3)  ath9k_htc  - AR9271/AR7010 USB (802.11n)"
    echo "  4)  carl9170   - AR9170/ZD1221 USB (802.11n)"
    echo "  5)  ath10k     - QCA9880/9882/9887/6174 (802.11ac)"
    echo "  6)  ath10k_pci - QCA6174/9377/9980 PCIe (802.11ac)"
    echo "  7)  ath11k     - QCA6390/QCN9074 (802.11ax Wi-Fi 6)"
    echo "  8)  ath11k_pci - AX200/AX201 PCIe (802.11ax)"
    echo "  9)  ath12k     - QCN9000/9224 (Wi-Fi 7 802.11be)"
    echo "  10) Install firmware for ath10k (all variants)"
    echo "  11) Install ALL Atheros modules"
    echo "  12) Back to Main Menu"
    echo ""
    read -rp "$(echo -e "${CYAN}Select option: ${NC}")" choice

    case "$choice" in
        1)  modprobe ath5k && log_success "ath5k loaded." || log_warn "ath5k unavailable." ;;
        2)  modprobe ath9k && log_success "ath9k loaded." ;;
        3)  modprobe ath9k_htc && log_success "ath9k_htc loaded."
            if [[ "$PKG_MGR" == "apt" ]]; then
                $PKG_INSTALL firmware-atheros 2>/dev/null
            fi ;;
        4)  modprobe carl9170 && log_success "carl9170 loaded." ;;
        5)  modprobe ath10k_core && log_success "ath10k_core loaded."
            install_ath10k_firmware ;;
        6)  modprobe ath10k_pci && log_success "ath10k_pci loaded." ;;
        7)  modprobe ath11k && log_success "ath11k loaded." ;;
        8)  modprobe ath11k_pci && log_success "ath11k_pci loaded." ;;
        9)  modprobe ath12k && log_success "ath12k loaded." ;;
        10) install_ath10k_firmware ;;
        11) install_atheros_all_modules ;;
        12) return ;;
        *)  log_warn "Invalid option." ;;
    esac
    pause_prompt
}

install_ath10k_firmware() {
    log_info "Installing ath10k firmware..."
    if [[ "$PKG_MGR" == "apt" ]]; then
        $PKG_INSTALL firmware-atheros 2>/dev/null || $PKG_INSTALL linux-firmware
    elif [[ "$PKG_MGR" == "dnf" ]]; then
        $PKG_INSTALL linux-firmware
    elif [[ "$PKG_MGR" == "pacman" ]]; then
        $PKG_INSTALL linux-firmware
    fi
    log_success "Atheros firmware installed."
}

install_atheros_all_modules() {
    ATHEROS_MODULES=(ath5k ath9k ath9k_htc ath9k_common carl9170
                     ath10k_core ath10k_pci ath10k_usb
                     ath11k ath11k_pci ath12k)
    for mod in "${ATHEROS_MODULES[@]}"; do
        modprobe "$mod" 2>/dev/null && log_success "$mod loaded" || log_warn "$mod unavailable"
    done
    install_ath10k_firmware
}

# =============================================================================
# SECTION 3: INTEL DRIVERS
# =============================================================================

install_intel_all() {
    log_section "INTEL - All 802.11 Drivers"

    echo -e "${WHITE}Devices Covered:${NC}"
    echo "  IPW2100                — 802.11b (ipw2100)"
    echo "  IPW2200                — 802.11b/g (ipw2200)"
    echo "  Intel 2915ABG/3945ABG  — 802.11a/b/g (iwlegacy/iwl3945)"
    echo "  Intel 4965AGN          — 802.11n (iwlegacy/iwl4965)"
    echo "  Intel 5100/5300/5350   — 802.11n (iwlwifi)"
    echo "  Intel 6000/6200/6300   — 802.11n (iwlwifi)"
    echo "  Intel 7260/7265        — 802.11ac (iwlwifi)"
    echo "  Intel 8260/8265        — 802.11ac (iwlwifi)"
    echo "  Intel 9260/9461/9560   — 802.11ac (iwlwifi)"
    echo "  Intel AX200/AX201      — 802.11ax Wi-Fi 6 (iwlwifi)"
    echo "  Intel AX210/AX211      — 802.11ax Wi-Fi 6E (iwlwifi)"
    echo "  Intel BE200            — Wi-Fi 7 802.11be (iwlwifi)"
    echo ""

    echo -e "${YELLOW}Choose Intel Driver:${NC}"
    echo "  1)  ipw2100    - Intel PRO/Wireless 2100 (802.11b)"
    echo "  2)  ipw2200    - Intel PRO/Wireless 2200BG (802.11b/g)"
    echo "  3)  iwl3945    - Intel 3945ABG (802.11a/b/g)"
    echo "  4)  iwl4965    - Intel 4965AGN (802.11n)"
    echo "  5)  iwlwifi    - Intel 5000-AX210 series (802.11n/ac/ax)"
    echo "  6)  Install Intel firmware (all variants)"
    echo "  7)  Install ALL Intel modules"
    echo "  8)  Back to Main Menu"
    echo ""
    read -rp "$(echo -e "${CYAN}Select option: ${NC}")" choice

    case "$choice" in
        1)  modprobe ipw2100 && log_success "ipw2100 loaded." ;;
        2)  modprobe ipw2200 && log_success "ipw2200 loaded." ;;
        3)  modprobe iwl3945 && log_success "iwl3945 loaded." ;;
        4)  modprobe iwl4965 && log_success "iwl4965 loaded." ;;
        5)  modprobe iwlwifi && log_success "iwlwifi loaded."
            install_intel_firmware ;;
        6)  install_intel_firmware ;;
        7)  install_intel_all_modules ;;
        8)  return ;;
        *)  log_warn "Invalid option." ;;
    esac
    pause_prompt
}

install_intel_firmware() {
    log_info "Installing Intel wireless firmware..."
    if [[ "$PKG_MGR" == "apt" ]]; then
        $PKG_INSTALL firmware-iwlwifi 2>/dev/null || $PKG_INSTALL linux-firmware
    elif [[ "$PKG_MGR" == "dnf" ]]; then
        $PKG_INSTALL linux-firmware
    elif [[ "$PKG_MGR" == "pacman" ]]; then
        $PKG_INSTALL linux-firmware
    fi
    log_success "Intel firmware installed."
}

install_intel_all_modules() {
    INTEL_MODULES=(ipw2100 ipw2200 iwl3945 iwl4965 iwlwifi)
    for mod in "${INTEL_MODULES[@]}"; do
        modprobe "$mod" 2>/dev/null && log_success "$mod loaded" || log_warn "$mod unavailable"
    done
    install_intel_firmware
}

# =============================================================================
# SECTION 4: BROADCOM DRIVERS
# =============================================================================

install_broadcom_all() {
    log_section "BROADCOM - All 802.11 Drivers"

    echo -e "${WHITE}Devices Covered:${NC}"
    echo "  BCM4306/BCM4311        — 802.11b/g (b43/b43legacy)"
    echo "  BCM4312/BCM4313        — 802.11b/g/n (b43/brcmsmac)"
    echo "  BCM4318/BCM4321        — 802.11a/b/g/n (b43)"
    echo "  BCM4322/BCM43224       — 802.11n (brcmsmac)"
    echo "  BCM43228/BCM43225      — 802.11n (brcmsmac)"
    echo "  BCM4360/BCM4352        — 802.11ac (broadcom-wl/wl DKMS)"
    echo "  BCM43430/BCM43455      — 802.11n/ac SDIO (brcmfmac)"
    echo "  BCM4356/BCM4371        — 802.11ac (brcmfmac)"
    echo "  BCM4375/BCM4389        — 802.11ax Wi-Fi 6 (brcmfmac)"
    echo ""

    echo -e "${YELLOW}Choose Broadcom Driver:${NC}"
    echo "  1)  b43legacy   - BCM4301/4306 rev < 3 (802.11b)"
    echo "  2)  b43         - BCM4306/4311/4312/4318 (802.11b/g/n)"
    echo "  3)  brcmsmac    - BCM4313/4321/4322/43224/43225/43228 (802.11n)"
    echo "  4)  brcmfmac    - BCM43430/43455/4356/4371/4375 (SDIO/USB)"
    echo "  5)  wl (DKMS)   - BCM4360/4352 (802.11ac) - broadcom-wl"
    echo "  6)  Install b43 firmware"
    echo "  7)  Install ALL Broadcom drivers"
    echo "  8)  Back to Main Menu"
    echo ""
    read -rp "$(echo -e "${CYAN}Select option: ${NC}")" choice

    case "$choice" in
        1)  modprobe b43legacy && log_success "b43legacy loaded." ;;
        2)  modprobe b43 && log_success "b43 loaded."
            install_b43_firmware ;;
        3)  modprobe brcmsmac && log_success "brcmsmac loaded." ;;
        4)  modprobe brcmfmac && log_success "brcmfmac loaded." ;;
        5)  install_broadcom_wl ;;
        6)  install_b43_firmware ;;
        7)  install_broadcom_all_modules ;;
        8)  return ;;
        *)  log_warn "Invalid option." ;;
    esac
    pause_prompt
}

install_b43_firmware() {
    log_info "Installing b43 firmware..."
    if [[ "$PKG_MGR" == "apt" ]]; then
        $PKG_INSTALL firmware-b43-installer firmware-b43legacy-installer 2>/dev/null
    elif [[ "$PKG_MGR" == "pacman" ]]; then
        $PKG_INSTALL b43-fwcutter
    fi
    log_success "b43 firmware installed."
}

install_broadcom_wl() {
    log_info "Installing broadcom-wl DKMS driver (BCM4360/4352)..."
    if [[ "$PKG_MGR" == "apt" ]]; then
        $PKG_INSTALL broadcom-sta-dkms 2>/dev/null || $PKG_INSTALL bcmwl-kernel-source
    elif [[ "$PKG_MGR" == "pacman" ]]; then
        $PKG_INSTALL broadcom-wl-dkms
    elif [[ "$PKG_MGR" == "dnf" ]]; then
        log_warn "Install via RPM Fusion: dnf install broadcom-wl"
    fi
    log_success "Broadcom WL driver installed."
}

install_broadcom_all_modules() {
    BROADCOM_MODULES=(b43legacy b43 brcmsmac brcmfmac brcmutil)
    for mod in "${BROADCOM_MODULES[@]}"; do
        modprobe "$mod" 2>/dev/null && log_success "$mod loaded" || log_warn "$mod unavailable"
    done
    install_b43_firmware
    install_broadcom_wl
}

# =============================================================================
# SECTION 5: RALINK / MEDIATEK DRIVERS
# =============================================================================

install_ralink_all() {
    log_section "RALINK / MEDIATEK - All 802.11 Drivers"

    echo -e "${WHITE}Devices Covered:${NC}"
    echo "  RT2500 (RT2560)        — 802.11b/g PCIe (rt2500pci)"
    echo "  RT2570 (USB)           — 802.11b/g USB (rt2500usb)"
    echo "  RT2561/RT2661          — 802.11a/b/g (rt61pci)"
    echo "  RT2571W/RT2671 (USB)   — 802.11a/b/g USB (rt73usb)"
    echo "  RT2860/RT2890          — 802.11n PCIe (rt2800pci)"
    echo "  RT2870/RT3070 (USB)    — 802.11n USB (rt2800usb)"
    echo "  RT3090/RT3091/RT3092   — 802.11n PCIe (rt2800pci)"
    echo "  RT3290                 — 802.11n PCIe (rt2800pci)"
    echo "  RT3572/RT5372 (USB)    — 802.11n USB (rt2800usb)"
    echo "  RT5390/RT5392          — 802.11n PCIe (rt2800pci)"
    echo "  RT5592                 — 802.11n dual-band (rt2800pci)"
    echo "  MT7601U (USB)          — 802.11n USB (mt7601u)"
    echo "  MT7610U (USB)          — 802.11ac USB (mt76x0u)"
    echo "  MT7612U/MT7632U (USB)  — 802.11ac USB (mt76x2u)"
    echo "  MT7615/MT7622          — 802.11ac PCIe (mt7615e)"
    echo "  MT7663/MT7668          — 802.11ac USB (mt7663u)"
    echo "  MT7921/MT7921U         — 802.11ax Wi-Fi 6 (mt7921e/mt7921u)"
    echo "  MT7922/MT7925          — 802.11ax Wi-Fi 6E/7 (mt7921e)"
    echo ""

    echo -e "${YELLOW}Choose Ralink/MediaTek Driver:${NC}"
    echo "  1)  rt2500pci  - RT2560 (802.11b/g PCIe)"
    echo "  2)  rt2500usb  - RT2570 (802.11b/g USB)"
    echo "  3)  rt61pci    - RT2561/RT2661 (802.11a/b/g PCIe)"
    echo "  4)  rt73usb    - RT2571W/RT2671 (802.11a/b/g USB)"
    echo "  5)  rt2800pci  - RT2860/RT3090/RT5390 (802.11n PCIe)"
    echo "  6)  rt2800usb  - RT2870/RT3070/RT5372 (802.11n USB)"
    echo "  7)  mt7601u    - MT7601U (802.11n USB)"
    echo "  8)  mt76x0u    - MT7610U (802.11ac USB)"
    echo "  9)  mt76x2u    - MT7612U/MT7632U (802.11ac USB)"
    echo "  10) mt7615e    - MT7615/MT7622 (802.11ac PCIe)"
    echo "  11) mt7663u    - MT7663/MT7668 (802.11ac USB)"
    echo "  12) mt7921e    - MT7921 (802.11ax Wi-Fi 6 PCIe)"
    echo "  13) mt7921u    - MT7921U (802.11ax Wi-Fi 6 USB)"
    echo "  14) Install ALL Ralink/MediaTek modules"
    echo "  15) Back to Main Menu"
    echo ""
    read -rp "$(echo -e "${CYAN}Select option: ${NC}")" choice

    case "$choice" in
        1)  modprobe rt2500pci && log_success "rt2500pci loaded." ;;
        2)  modprobe rt2500usb && log_success "rt2500usb loaded." ;;
        3)  modprobe rt61pci && log_success "rt61pci loaded." ;;
        4)  modprobe rt73usb && log_success "rt73usb loaded." ;;
        5)  modprobe rt2800pci && log_success "rt2800pci loaded." ;;
        6)  modprobe rt2800usb && log_success "rt2800usb loaded." ;;
        7)  modprobe mt7601u && log_success "mt7601u loaded." ;;
        8)  modprobe mt76x0u && log_success "mt76x0u loaded." ;;
        9)  modprobe mt76x2u && log_success "mt76x2u loaded." ;;
        10) modprobe mt7615e && log_success "mt7615e loaded." ;;
        11) modprobe mt7663u && log_success "mt7663u loaded." ;;
        12) modprobe mt7921e && log_success "mt7921e loaded." ;;
        13) modprobe mt7921u && log_success "mt7921u loaded." ;;
        14) install_ralink_all_modules ;;
        15) return ;;
        *)  log_warn "Invalid option." ;;
    esac
    pause_prompt
}

install_ralink_all_modules() {
    RALINK_MODULES=(
        rt2500pci rt2500usb rt61pci rt73usb
        rt2800lib rt2800pci rt2800usb
        mt7601u mt76x0u mt76x0e mt76x2u mt76x2e
        mt7615e mt7663u mt7915e mt7921e mt7921u
    )
    for mod in "${RALINK_MODULES[@]}"; do
        modprobe "$mod" 2>/dev/null && log_success "$mod loaded" || log_warn "$mod unavailable"
    done
}

# =============================================================================
# SECTION 6: INTERSIL / PRISM DRIVERS
# =============================================================================

install_intersil_all() {
    log_section "INTERSIL / PRISM - All 802.11 Drivers"

    echo -e "${WHITE}Devices Covered:${NC}"
    echo "  Prism2/2.5/3 (ISL3873)  — 802.11b (hostap_pci/cs/plx)"
    echo "  PrismGT (ISL3877/3880)  — 802.11a/b/g (p54pci/usb)"
    echo "  Prism54 (ISL3890)       — 802.11a/b/g (p54pci)"
    echo "  ACX100/ACX111 (TI)      — 802.11b/g (acx - legacy)"
    echo ""

    echo -e "${YELLOW}Choose Intersil/Prism Driver:${NC}"
    echo "  1)  hostap_pci  - Prism2/2.5/3 PCI (802.11b)"
    echo "  2)  hostap_cs   - Prism2/2.5 CardBus (802.11b)"
    echo "  3)  p54pci      - PrismGT/Prism54 PCIe (802.11a/b/g)"
    echo "  4)  p54usb      - PrismGT USB (802.11a/b/g)"
    echo "  5)  Install ALL Intersil modules"
    echo "  6)  Back to Main Menu"
    echo ""
    read -rp "$(echo -e "${CYAN}Select option: ${NC}")" choice

    case "$choice" in
        1)  modprobe hostap_pci && log_success "hostap_pci loaded." ;;
        2)  modprobe hostap_cs && log_success "hostap_cs loaded." ;;
        3)  modprobe p54pci && log_success "p54pci loaded." ;;
        4)  modprobe p54usb && log_success "p54usb loaded." ;;
        5)  for mod in hostap hostap_pci hostap_cs hostap_plx p54common p54pci p54usb; do
                modprobe "$mod" 2>/dev/null && log_success "$mod loaded" || log_warn "$mod unavailable"
            done ;;
        6)  return ;;
        *)  log_warn "Invalid option." ;;
    esac
    pause_prompt
}

# =============================================================================
# SECTION 7: MARVELL DRIVERS
# =============================================================================

install_marvell_all() {
    log_section "MARVELL - All 802.11 Drivers"

    echo -e "${WHITE}Devices Covered:${NC}"
    echo "  Libertas (88W8385)      — 802.11b/g SDIO/USB (libertas)"
    echo "  88W8686/88W8688         — 802.11b/g/n (libertas_sdio)"
    echo "  88W8897/88W8997         — 802.11n/ac (mwifiex_pcie/sdio/usb)"
    echo "  88W8364                 — 802.11n (mwl8k)"
    echo "  88W8764/88W8366         — 802.11n (mwl8k)"
    echo ""

    echo -e "${YELLOW}Choose Marvell Driver:${NC}"
    echo "  1)  libertas      - 88W8385/8686/8688 (802.11b/g)"
    echo "  2)  mwifiex_pcie  - 88W8897 PCIe (802.11n/ac)"
    echo "  3)  mwifiex_usb   - 88W8897 USB (802.11n/ac)"
    echo "  4)  mwifiex_sdio  - 88W8897 SDIO (802.11n/ac)"
    echo "  5)  mwl8k         - 88W8364/8764/8366 (802.11n)"
    echo "  6)  Install ALL Marvell modules"
    echo "  7)  Back to Main Menu"
    echo ""
    read -rp "$(echo -e "${CYAN}Select option: ${NC}")" choice

    case "$choice" in
        1)  modprobe libertas && log_success "libertas loaded." ;;
        2)  modprobe mwifiex_pcie && log_success "mwifiex_pcie loaded." ;;
        3)  modprobe mwifiex_usb && log_success "mwifiex_usb loaded." ;;
        4)  modprobe mwifiex_sdio && log_success "mwifiex_sdio loaded." ;;
        5)  modprobe mwl8k && log_success "mwl8k loaded." ;;
        6)  for mod in libertas libertas_usb libertas_sdio mwifiex mwifiex_pcie mwifiex_usb mwifiex_sdio mwl8k; do
                modprobe "$mod" 2>/dev/null && log_success "$mod loaded" || log_warn "$mod unavailable"
            done ;;
        7)  return ;;
        *)  log_warn "Invalid option." ;;
    esac
    pause_prompt
}

# =============================================================================
# SECTION 8: ZYDAS / ZONET DRIVERS
# =============================================================================

install_zydas_all() {
    log_section "ZYDAS / ZONET - All 802.11 Drivers"

    echo -e "${WHITE}Devices Covered:${NC}"
    echo "  ZD1201 (USB)            — 802.11b USB (zd1201)"
    echo "  ZD1211/ZD1211B (USB)    — 802.11b/g USB (zd1211rw)"
    echo "  ZD1221 (AR9170)         — 802.11n USB (carl9170)"
    echo ""

    echo -e "${YELLOW}Choose ZyDAS Driver:${NC}"
    echo "  1)  zd1201    - ZD1201 USB (802.11b)"
    echo "  2)  zd1211rw  - ZD1211/ZD1211B USB (802.11b/g)"
    echo "  3)  carl9170  - ZD1221/AR9170 USB (802.11n)"
    echo "  4)  Install ALL ZyDAS modules"
    echo "  5)  Back to Main Menu"
    echo ""
    read -rp "$(echo -e "${CYAN}Select option: ${NC}")" choice

    case "$choice" in
        1)  modprobe zd1201 && log_success "zd1201 loaded." ;;
        2)  modprobe zd1211rw && log_success "zd1211rw loaded." ;;
        3)  modprobe carl9170 && log_success "carl9170 loaded." ;;
        4)  for mod in zd1201 zd1211rw carl9170; do
                modprobe "$mod" 2>/dev/null && log_success "$mod loaded" || log_warn "$mod unavailable"
            done ;;
        5)  return ;;
        *)  log_warn "Invalid option." ;;
    esac
    pause_prompt
}

# =============================================================================
# SECTION 9: ATMEL DRIVERS
# =============================================================================

install_atmel_all() {
    log_section "ATMEL - All 802.11 Drivers"

    echo -e "${WHITE}Devices Covered:${NC}"
    echo "  AT76C502/AT76C503       — 802.11b (atmel)"
    echo "  AT76C504/AT76C505       — 802.11b (atmel)"
    echo "  AT76C506 (USB)          — 802.11b USB (at76c50x-usb)"
    echo ""

    echo -e "${YELLOW}Choose Atmel Driver:${NC}"
    echo "  1)  atmel         - AT76C502/503/504/505 (802.11b)"
    echo "  2)  atmel_pci     - AT76C504 PCI (802.11b)"
    echo "  3)  atmel_cs      - AT76C502 CardBus (802.11b)"
    echo "  4)  at76c50x-usb  - AT76C506 USB (802.11b)"
    echo "  5)  Install ALL Atmel modules"
    echo "  6)  Back to Main Menu"
    echo ""
    read -rp "$(echo -e "${CYAN}Select option: ${NC}")" choice

    case "$choice" in
        1)  modprobe atmel && log_success "atmel loaded." ;;
        2)  modprobe atmel_pci && log_success "atmel_pci loaded." ;;
        3)  modprobe atmel_cs && log_success "atmel_cs loaded." ;;
        4)  modprobe at76c50x_usb && log_success "at76c50x-usb loaded." ;;
        5)  for mod in atmel atmel_pci atmel_cs at76c50x_usb; do
                modprobe "$mod" 2>/dev/null && log_success "$mod loaded" || log_warn "$mod unavailable"
            done ;;
        6)  return ;;
        *)  log_warn "Invalid option." ;;
    esac
    pause_prompt
}

# =============================================================================
# SECTION 10: CONEXANT / AGERE / HERMES DRIVERS
# =============================================================================

install_conexant_all() {
    log_section "CONEXANT / AGERE / HERMES - All 802.11 Drivers"

    echo -e "${WHITE}Devices Covered:${NC}"
    echo "  Agere/Lucent Hermes     — 802.11b (orinoco_pci/cs/usb)"
    echo "  Orinoco Gold/Silver     — 802.11b (orinoco)"
    echo "  Conexant CX20756        — 802.11b/g (rndis_wlan)"
    echo "  Symbol 802.11b          — 802.11b (orinoco)"
    echo ""

    echo -e "${YELLOW}Choose Conexant/Agere/Hermes Driver:${NC}"
    echo "  1)  orinoco       - Agere/Lucent Hermes (802.11b)"
    echo "  2)  orinoco_pci   - Hermes PCI (802.11b)"
    echo "  3)  orinoco_cs    - Hermes CardBus (802.11b)"
    echo "  4)  orinoco_usb   - Hermes USB (802.11b)"
    echo "  5)  rndis_wlan    - RNDIS WiFi USB adapters (802.11b/g)"
    echo "  6)  Install ALL Conexant/Hermes modules"
    echo "  7)  Back to Main Menu"
    echo ""
    read -rp "$(echo -e "${CYAN}Select option: ${NC}")" choice

    case "$choice" in
        1)  modprobe orinoco && log_success "orinoco loaded." ;;
        2)  modprobe orinoco_pci && log_success "orinoco_pci loaded." ;;
        3)  modprobe orinoco_cs && log_success "orinoco_cs loaded." ;;
        4)  modprobe orinoco_usb && log_success "orinoco_usb loaded." ;;
        5)  modprobe rndis_wlan && log_success "rndis_wlan loaded." ;;
        6)  for mod in orinoco orinoco_pci orinoco_cs orinoco_usb rndis_wlan; do
                modprobe "$mod" 2>/dev/null && log_success "$mod loaded" || log_warn "$mod unavailable"
            done ;;
        7)  return ;;
        *)  log_warn "Invalid option." ;;
    esac
    pause_prompt
}

# =============================================================================
# SECTION 11: INSTALL ALL DRIVERS (MEGA INSTALL)
# =============================================================================

install_all_drivers() {
    log_section "MEGA INSTALL — ALL 802.11 Wireless Drivers"
    log_warn "This will attempt to install and load ALL known 802.11 drivers."
    log_warn "This may take several minutes. Ensure internet connectivity."
    echo ""
    read -rp "$(echo -e "${RED}Are you sure? [y/N]: ${NC}")" confirm
    [[ "$confirm" != "y" && "$confirm" != "Y" ]] && return

    log_info "Step 1/7: Installing dependencies..."
    install_deps

    log_info "Step 2/7: Installing firmware packages..."
    if [[ "$PKG_MGR" == "apt" ]]; then
        $PKG_INSTALL linux-firmware firmware-iwlwifi firmware-atheros \
                     firmware-b43-installer firmware-b43legacy-installer \
                     firmware-ralink firmware-realtek \
                     broadcom-sta-dkms 2>/dev/null
    elif [[ "$PKG_MGR" == "dnf" ]]; then
        $PKG_INSTALL linux-firmware iwl*firmware 2>/dev/null
    elif [[ "$PKG_MGR" == "pacman" ]]; then
        $PKG_INSTALL linux-firmware b43-fwcutter broadcom-wl-dkms 2>/dev/null
    fi

    log_info "Step 3/7: Loading Realtek modules..."
    install_realtek_in_kernel_all

    log_info "Step 4/7: Loading Atheros/Qualcomm modules..."
    install_atheros_all_modules

    log_info "Step 5/7: Loading Intel modules..."
    install_intel_all_modules

    log_info "Step 6/7: Loading Broadcom modules..."
    install_broadcom_all_modules

    log_info "Step 7/7: Loading Ralink/MediaTek, Intersil, Marvell, ZyDAS, Atmel, Hermes modules..."
    install_ralink_all_modules

    for mod in hostap hostap_pci hostap_cs p54common p54pci p54usb; do
        modprobe "$mod" 2>/dev/null && log_success "$mod loaded" || log_warn "$mod unavailable"
    done
    for mod in libertas mwifiex mwifiex_pcie mwifiex_usb mwl8k; do
        modprobe "$mod" 2>/dev/null && log_success "$mod loaded" || log_warn "$mod unavailable"
    done
    for mod in zd1201 zd1211rw carl9170; do
        modprobe "$mod" 2>/dev/null && log_success "$mod loaded" || log_warn "$mod unavailable"
    done
    for mod in atmel at76c50x_usb; do
        modprobe "$mod" 2>/dev/null && log_success "$mod loaded" || log_warn "$mod unavailable"
    done
    for mod in orinoco orinoco_pci rndis_wlan; do
        modprobe "$mod" 2>/dev/null && log_success "$mod loaded" || log_warn "$mod unavailable"
    done

    log_info "Installing DKMS out-of-tree drivers (RTW89, RTL8812AU, RTL88x2BU)..."
    install_rtw89
    install_rtl8812au
    install_rtl88x2bu

    echo ""
    log_success "MEGA INSTALL COMPLETE."
    log_info "Loaded modules:"
    lsmod | grep -E "rtl|ath|iwl|ipw|b43|brcm|rt2|mt7|p54|carl|zd|libertas|mwi|orinoco|hostap|atmel" | awk '{print "  ✓ "$1}'
    pause_prompt
}

# =============================================================================
# SECTION 12: DRIVER STATUS / DIAGNOSTICS
# =============================================================================

show_driver_status() {
    log_section "Wireless Driver Status & Diagnostics"

    echo -e "${CYAN}--- Currently Loaded Wireless Modules ---${NC}"
    lsmod | grep -E "mac80211|cfg80211|rtl|ath|iwl|ipw|b43|brcm|rt2|mt7|p54|carl|zd|libertas|mwi|orinoco|hostap|atmel|wl" \
          | awk '{printf "  %-30s %s\n", $1, "(size: "$2")"}' \
          || echo "  No wireless modules loaded."

    echo ""
    echo -e "${CYAN}--- Wireless Interfaces ---${NC}"
    ip link show | grep -E "^[0-9]+:.*wl|wlan|wifi" || echo "  None found."

    echo ""
    echo -e "${CYAN}--- dmesg Wireless Errors (last 20) ---${NC}"
    dmesg | grep -iE "wlan|wifi|wireless|rtl|ath|iwl|brcm|mt76|firmware" | tail -20 || echo "  No relevant dmesg entries."

    echo ""
    echo -e "${CYAN}--- Kernel Version ---${NC}"
    uname -r

    echo ""
    echo -e "${CYAN}--- Wireless Tools ---${NC}"
    for tool in iw iwconfig iwlist rfkill hostapd wpa_supplicant airmon-ng; do
        if command -v "$tool" &>/dev/null; then
            echo -e "  ${GREEN}✓${NC} $tool found: $(command -v $tool)"
        else
            echo -e "  ${RED}✗${NC} $tool not found"
        fi
    done
    pause_prompt
}

# =============================================================================
# MAIN MENU
# =============================================================================

main_menu() {
    while true; do
        banner
        echo -e "${WHITE}  [MAIN MENU] — Select a Driver Section:${NC}"
        echo ""
        echo -e "  ${CYAN}[1]${NC}  Realtek Drivers     (RTL8187 → RTL8852/Wi-Fi 6)"
        echo -e "  ${CYAN}[2]${NC}  Atheros/Qualcomm     (ath5k → ath12k/Wi-Fi 7)"
        echo -e "  ${CYAN}[3]${NC}  Intel Drivers        (IPW2100 → AX210/BE200)"
        echo -e "  ${CYAN}[4]${NC}  Broadcom Drivers     (b43legacy → brcmfmac/wl)"
        echo -e "  ${CYAN}[5]${NC}  Ralink/MediaTek      (RT2500 → MT7925/Wi-Fi 7)"
        echo -e "  ${CYAN}[6]${NC}  Intersil/Prism       (Prism2/2.5/3/GT/54)"
        echo -e "  ${CYAN}[7]${NC}  Marvell Drivers      (Libertas → mwifiex)"
        echo -e "  ${CYAN}[8]${NC}  ZyDAS/Zonet          (ZD1201 → ZD1221)"
        echo -e "  ${CYAN}[9]${NC}  Atmel Drivers        (AT76C502 → AT76C506)"
        echo -e "  ${CYAN}[10]${NC} Conexant/Agere/Hermes (Orinoco/rndis_wlan)"
        echo ""
        echo -e "  ${GREEN}[11]${NC} DETECT My Wireless Hardware"
        echo -e "  ${YELLOW}[12]${NC} MEGA INSTALL — Download & Install ALL Drivers"
        echo -e "  ${BLUE}[13]${NC} Driver Status / Diagnostics"
        echo -e "  ${RED}[0]${NC}  Exit"
        echo ""
        read -rp "$(echo -e "${WHITE}  anon@g00nz:~\$ ${NC}")" option

        case "$option" in
            1)  install_realtek_all ;;
            2)  install_atheros_all ;;
            3)  install_intel_all ;;
            4)  install_broadcom_all ;;
            5)  install_ralink_all ;;
            6)  install_intersil_all ;;
            7)  install_marvell_all ;;
            8)  install_zydas_all ;;
            9)  install_atmel_all ;;
            10) install_conexant_all ;;
            11) detect_hardware ;;
            12) install_all_drivers ;;
            13) show_driver_status ;;
            0)  echo -e "\n${RED}  [ Exiting Anon's Mega Driver ]${NC}\n"; exit 0 ;;
            *)  log_warn "Invalid option. Try again." ; sleep 1 ;;
        esac
    done
}

# =============================================================================
# ENTRY POINT
# =============================================================================

require_root
detect_pkg_manager
main_menu

