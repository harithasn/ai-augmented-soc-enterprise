#!/usr/bin/env bash
set -euo pipefail

sudo apt update
sudo apt install -y python3-pip python3-venv git

if [[ ! -d "logai" ]]; then
  git clone https://github.com/salesforce/logai.git
fi

python3 -m venv venv
# shellcheck source=/dev/null
source venv/bin/activate
pip install --upgrade pip
pip install logai "logai[deep-learning]" "logai[gui]" "logai[dev]"

echo "[*] Start the LogAI dashboard with:"
echo "    cd logai && export PYTHONPATH=. && python3 gui/application.py"
echo "    Then open http://127.0.0.1:8050/"
