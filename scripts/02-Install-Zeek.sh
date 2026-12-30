#!/usr/bin/env bash
set -euo pipefail

echo 'deb http://download.opensuse.org/repositories/security:/zeek/xUbuntu_22.04/ /' | sudo tee /etc/apt/sources.list.d/security:zeek.list
curl -fsSL https://download.opensuse.org/repositories/security:zeek/xUbuntu_22.04/Release.key | gpg --dearmor | sudo tee /etc/apt/trusted.gpg.d/security_zeek.gpg > /dev/null
sudo apt update
sudo apt install -y zeek

if ! grep -q '/opt/zeek/bin' ~/.bashrc; then
  echo 'export PATH=/opt/zeek/bin:$PATH' >> ~/.bashrc
fi

/opt/zeek/bin/zeek --version
