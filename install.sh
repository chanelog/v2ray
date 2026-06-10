#!/bin/bash

# ==========================================
# TUNNELING MANAGEMENT PANEL
# VMESS & VLESS WS TLS/NTLS
# Debian & Ubuntu
# ==========================================

clear

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${GREEN}"
echo "========================================="
echo "      TUNNELING PANEL INSTALLER"
echo "========================================="
echo -e "${NC}"

# Root Check
if [[ $EUID -ne 0 ]]; then
   echo "Please run as root"
   exit 1
fi

# OS Detection
source /etc/os-release

if [[ "$ID" != "ubuntu" && "$ID" != "debian" ]]; then
    echo "Unsupported Operating System"
    exit 1
fi

# Architecture Detection
ARCH=$(uname -m)

case $ARCH in
    x86_64)
        XRAY_FILE="Xray-linux-64.zip"
        ;;
    aarch64)
        XRAY_FILE="Xray-linux-arm64-v8a.zip"
        ;;
    *)
        echo "Unsupported Architecture"
        exit 1
        ;;
esac

echo ""
echo "OS      : $PRETTY_NAME"
echo "ARCH    : $ARCH"
echo ""

# Install Dependency
apt update -y

apt install -y \
curl \
wget \
unzip \
zip \
jq \
socat \
cron \
net-tools \
htop \
vnstat \
bc \
git \
tar \
openssl \
ca-certificates

mkdir -p /etc/tunneling
mkdir -p /etc/tunneling/ssl
mkdir -p /etc/tunneling/config
mkdir -p /etc/tunneling/logs

touch /etc/tunneling/vmess.db
touch /etc/tunneling/vless.db

echo ""
echo "Directory Created Successfully"
echo ""

# Input Domain
read -rp "Input Domain : " DOMAIN

echo "$DOMAIN" > /etc/tunneling/domain

echo ""
echo "Domain Saved : $DOMAIN"
echo ""

echo "Installer Stage 1 Completed"
echo "Next Stage : SSL, Xray, Nginx, Dropbear"
