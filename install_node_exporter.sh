#!/bin/bash
# Script para instalar Node Exporter de Prometheus en un sistema Linux (ARM64 o AMD64)
# Este script descarga, instala y configura Node Exporter como un servicio systemd.
# Variables
VERSION="1.9.1"
ARCH="linux-$(dpkg --print-architecture)" #Si se requiere manual con: linux-armv7 linux-amd64 linux-arm64
USER="nodeusr"
SERVICE_FILE="/etc/systemd/system/node_exporter.service"

echo "=== Instalando Node Exporter v$VERSION para $ARCH ==="

wget https://github.com/prometheus/node_exporter/releases/download/v$VERSION/node_exporter-$VERSION.$ARCH.tar.gz
tar xvfz node_exporter-$VERSION.$ARCH.tar.gz
cd node_exporter-$VERSION.$ARCH
sudo mv node_exporter /usr/local/bin/

if id "$USER" &>/dev/null; then
    echo "Usuario $USER ya existe, continuando..."
else
    echo "Creando usuario $USER..."
    sudo useradd -rs /bin/false $USER
fi

echo "Creando servicio systemd en $SERVICE_FILE..."
sudo bash -c "cat > $SERVICE_FILE" <<EOL
[Unit]
Description=Node Exporter
After=network.target

[Service]
User=$USER
ExecStart=/usr/local/bin/node_exporter
Restart=always

[Install]
WantedBy=default.target
EOL

sudo systemctl daemon-reload
sudo systemctl enable node_exporter
sudo systemctl start node_exporter

echo "=== Node Exporter instalado y corriendo en puerto 9100 ==="
systemctl status node_exporter --no-pager
