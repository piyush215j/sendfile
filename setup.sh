#!/usr/bin/env bash

set -e

echo "[+] Updating system..."
sudo apt update

echo "[+] Installing Docker..."
sudo apt install -y docker.io

echo "[+] Enabling Docker..."
sudo systemctl enable docker
sudo systemctl start docker

echo "[+] Removing old containers if they exist..."
sudo docker rm -f dvwa juice-shop 2>/dev/null || true

echo "[+] Pulling latest DVWA..."
sudo docker pull vulnerables/web-dvwa:latest

echo "[+] Pulling latest Juice Shop..."
sudo docker pull bkimminich/juice-shop:latest

echo "[+] Starting DVWA..."
sudo docker run -d \
  --name dvwa \
  --restart unless-stopped \
  -p 8080:80 \
  vulnerables/web-dvwa:latest

echo "[+] Starting Juice Shop..."
sudo docker run -d \
  --name juice-shop \
  --restart unless-stopped \
  -p 3000:3000 \
  bkimminich/juice-shop:latest

IP=$(hostname -I | awk '{print $1}')

echo ""
echo "================================="
echo "Lab Ready"
echo "================================="
echo "DVWA      : http://$IP:8080"
echo "Juice Shop: http://$IP:3000"
echo "================================="
