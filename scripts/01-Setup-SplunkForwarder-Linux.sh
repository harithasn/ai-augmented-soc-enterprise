#!/usr/bin/env bash
set -euo pipefail

SPLUNK_HOST="${1:-10.0.2.6}"
SPLUNK_PORT="${2:-9997}"
UF_DIR="/opt/splunkforwarder"

if [[ ! -x "${UF_DIR}/bin/splunk" ]]; then
  echo "[!] Splunk Universal Forwarder not found in ${UF_DIR}."
  echo "    Download and extract splunkforwarder-10.4.0-f798d4d49089-linux-amd64.tgz to /opt first."
  exit 1
fi

read -r -p "Splunk admin username: " SPLUNK_USER
read -r -s -p "Splunk admin password: " SPLUNK_PASS
echo ""

sudo "${UF_DIR}/bin/splunk" add forward-server "${SPLUNK_HOST}:${SPLUNK_PORT}" -auth "${SPLUNK_USER}:${SPLUNK_PASS}"
sudo "${UF_DIR}/bin/splunk" add monitor /var/log/auth.log -index main -sourcetype syslog
sudo "${UF_DIR}/bin/splunk" add monitor /var/log/syslog -index main -sourcetype syslog
sudo "${UF_DIR}/bin/splunk" add monitor /var/log -index main -sourcetype syslog
sudo "${UF_DIR}/bin/splunk" restart
