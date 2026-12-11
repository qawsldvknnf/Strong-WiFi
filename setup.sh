#!/usr/bin/env bash

# Strong WiFi - Setup Script
# إعداد وتجهيز المتطلبات الأساسية لتشغيل الأداة على Linux.

set -Eeuo pipefail

PROJECT_NAME="Strong WiFi"
SCRIPT_NAME="wiFi.py"

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
RESET='\033[0m'

info()    { echo -e "${CYAN}[*]${RESET} $1"; }
success() { echo -e "${GREEN}[+]${RESET} $1"; }
warning() { echo -e "${YELLOW}[!]${RESET} $1"; }
error()   { echo -e "${RED}[-]${RESET} $1" >&2; }

echo
echo -e "${CYAN}====================================${RESET}"
echo -e "       ${GREEN}${PROJECT_NAME} - Setup${RESET}"
echo -e "${CYAN}====================================${RESET}"
echo

# تأكد من تشغيل السكربت على Linux.
if [[ "$(uname -s)" != "Linux" ]]; then
    error "هذه الأداة مخصصة لأنظمة Linux."
    exit 1
fi

# تأكد من وجود ملف البرنامج بجانب setup.sh.
if [[ ! -f "$SCRIPT_NAME" ]]; then
    error "لم يتم العثور على $SCRIPT_NAME."
    warning "ضع setup.sh بجانب ملف wiFi.py ثم أعد التشغيل."
    exit 1
fi

# التحقق من Python 3.
if ! command -v python3 >/dev/null 2>&1; then
    error "Python 3 غير مثبت."
    echo "ثبّت Python 3 باستخدام مدير الحزم الخاص بتوزيعتك، ثم أعد تشغيل هذا الملف."
    exit 1
fi

PYTHON_VERSION="$(python3 -c 'import sys; print(f"{sys.version_info.major}.{sys.version_info.minor}")')"
success "تم العثور على Python $PYTHON_VERSION."

# لا توجد مكتبات خارجية مطلوبة من pip.
info "فحص مكتبات Python..."
if python3 -c 'import subprocess, sys, os, time, string' >/dev/null 2>&1; then
    success "جميع مكتبات Python المطلوبة متوفرة."
else
    error "تعذر تحميل إحدى مكتبات Python القياسية."
    exit 1
fi

# التحقق من nmcli الذي يأتي مع NetworkManager.
if ! command -v nmcli >/dev/null 2>&1; then
    error "لم يتم العثور على nmcli."
    warning "الأداة تحتاج إلى NetworkManager."
    echo
    echo "ثبّت NetworkManager من مستودعات توزيعتك، ثم أعد تشغيل setup.sh."
    echo "أمثلة:"
    echo "  Debian / Ubuntu / Kali: sudo apt install network-manager"
    echo "  Fedora:                 sudo dnf install NetworkManager"
    echo "  Arch Linux:             sudo pacman -S networkmanager"
    exit 1
fi

success "تم العثور على nmcli."

# منح ملف البرنامج صلاحية التنفيذ.
if chmod +x "$SCRIPT_NAME"; then
    success "تم منح $SCRIPT_NAME صلاحية التنفيذ."
else
    warning "تعذر منح صلاحية التنفيذ؛ يمكنك تشغيله باستخدام python3 wiFi.py."
fi

echo
success "اكتمل إعداد ${PROJECT_NAME} بنجاح."
echo
echo "لتشغيل الأداة:"
echo -e "  ${GREEN}python3 wiFi.py${RESET}"
echo
warning "استخدم الأداة فقط على شبكات Wi-Fi التي تملكها أو لديك تصريح صريح لاختبارها."
echo
