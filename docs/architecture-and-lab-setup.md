# Architecture & Lab Setup

1. **Network Isolation**: Configure VirtualBox/VMware with Host-Only (`vboxnet0`) or NAT networking between Windows Server 2022 (`10.0.2.6`, NAT `10.0.2.15`) and Ubuntu 22.04 (`LabVM`).
2. **SIEM (Splunk Enterprise)**: Install Splunk Enterprise on Windows Server 2022 (`localhost:8000`), enable receiving on TCP port `9997`, and allow inbound TCP `9997` in Windows Defender Firewall.
3. **Log Forwarding**: Install Splunk Universal Forwarder (`10.4.0`) on `LabVM`, monitor `/var/log/auth.log`, `/var/log/syslog`, and `/var/log`, and forward to `10.0.2.6:9997`.
4. **Network Monitoring (Zeek)**: Install Zeek `8.0.5` via the openSUSE security repository and add `/opt/zeek/bin` to `PATH`.
5. **AI Log Analysis (LogAI)**: Install `salesforce/logai` inside a Python 3.10 virtual environment and run the Dash UI on `http://127.0.0.1:8050/`.
6. **SOAR (Shuffle)**: Deploy Shuffle via `docker-compose up -d` (`shuffle-frontend` on `3001`, `shuffle-backend` on `5001`, `shuffle-opensearch` on `9200`, `shuffle-orborus`).
