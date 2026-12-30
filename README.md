# AI-Augmented SOC Implementation for Enterprise Threat Detection and Response

Course-end cybersecurity project by **Haritha S Nair** (`harithasarachandran@gmail.com`), implementing a mini Security Operations Center (SOC) that combines **Splunk Enterprise (SIEM)**, **Zeek (Network Monitoring)**, **Salesforce LogAI (AI-based Log Analysis)**, **Shuffle (SOAR)**, and **MITRE ATT&CK / D3FEND control mapping** across isolated Windows Server 2022 and Ubuntu Linux VMs.

## Architecture Overview

| Layer | Component | Lab Details |
|---|---|---|
| SIEM & Log Ingestion | Splunk Enterprise + Universal Forwarder (`10.4.0`) | Windows Server 2022 (`10.0.2.6:8000` / receiving TCP `9997`) + Linux `LabVM` |
| Network Monitoring | Zeek (`8.0.5`) | Installed on Ubuntu 22.04 `LabVM` via openSUSE security repo |
| AI Log Analysis | Salesforce LogAI | Python venv, Dash GUI (`http://127.0.0.1:8050/`) for summarization, clustering, and anomaly detection |
| SOAR Automation | Shuffle (`docker-compose`) | Frontend (`http://localhost:3001`), Backend (`5001`), OpenSearch (`9200`), Orborus |
| Threat Mapping & Gap Analysis | MITRE D3FEND & ATT&CK Lookups | Splunk CSV lookups (`d3fend_techniques.csv`, `controls_inventory.csv`, `attack_mitigation_to_d3fend.csv`) |

## Repository Structure

```text
ai-augmented-soc-enterprise/
├── README.md
├── LICENSE
├── .gitignore
├── scripts/
│   ├── 01-Setup-SplunkForwarder-Linux.sh
│   ├── 02-Install-Zeek.sh
│   ├── 03-Setup-LogAI.sh
│   └── 04-Deploy-Shuffle-SOAR.sh
├── splunk/
│   ├── queries.spl
│   └── lookups/
│       ├── d3fend_techniques.sample.csv
│       ├── controls_inventory.sample.csv
│       └── attack_mitigation_to_d3fend.sample.csv
└── docs/
    ├── architecture-and-lab-setup.md
    └── gap-analysis-report.md
```

## Quick Start

1. **Linux Universal Forwarder** (forwards `/var/log/auth.log`, `/var/log/syslog`, and `/var/log` to Splunk `10.0.2.6:9997`)
   ```bash
   ./scripts/01-Setup-SplunkForwarder-Linux.sh 10.0.2.6 9997
   ```
2. **Zeek Network Sensor**
   ```bash
   ./scripts/02-Install-Zeek.sh
   ```
3. **LogAI Web Dashboard**
   ```bash
   ./scripts/03-Setup-LogAI.sh
   ```
4. **Shuffle SOAR Stack**
   ```bash
   ./scripts/04-Deploy-Shuffle-SOAR.sh
   ```

> **Security Note:** Avoid hardcoding Splunk credentials (like `-auth Administrator:pass@123`) in shared scripts; pass them via interactive prompt or environment variables.
