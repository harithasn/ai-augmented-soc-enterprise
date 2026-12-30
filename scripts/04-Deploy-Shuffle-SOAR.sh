#!/usr/bin/env bash
set -euo pipefail

sudo apt update
sudo apt install -y docker.io docker-compose git

if [[ ! -d "Shuffle" ]]; then
  git clone https://github.com/Shuffle/Shuffle.git
fi

cd Shuffle
sudo docker-compose up -d
sudo docker ps | grep shuffle
echo "[*] Shuffle UI: http://localhost:3001"
