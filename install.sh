#!/bin/bash

clear
echo "=================================="
echo "  Ryzo Cloud Pterodactyl Installer "
echo "  Made by Arnav Sharma             "
echo "=================================="
sleep 2

if [ "$EUID" -ne 0 ]; then
  echo "❌ Please run as root"
  exit 1
fi

apt update -y
apt install -y curl wget sudo

echo "🐳 Installing Docker..."
curl -fsSL https://get.docker.com | bash

systemctl enable docker
systemctl start docker

echo "🛠 Installing Wings..."
mkdir -p /etc/pterodactyl
curl -L -o /usr/local/bin/wings https://github.com/pterodactyl/wings/releases/latest/download/wings_linux_amd64
chmod +x /usr/local/bin/wings

echo "✅ Installation completed"
