# Azure FinOps & Observability Automation

![PowerShell](https://img.shields.io/badge/PowerShell-7+-5391FE?style=flat-square&logo=powershell&logoColor=white)
![Python](https://img.shields.io/badge/Python-3.11+-3776AB?style=flat-square&logo=python&logoColor=white)
![Azure Monitor](https://img.shields.io/badge/Observability-Azure_Monitor-0078D4?style=flat-square&logo=microsoftazure&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-10B981?style=flat-square)

Production-ready PowerShell and Python automation runbooks for Azure Monitor observability auditing, unused resource detection, and Azure Policy tagging governance.

## Automation Flow

```mermaid
flowchart LR
    A[Azure Subscriptions] --> B[Unused Resource Audit]
    A --> C[Azure Monitor Alert Audit]
    A --> D[Azure Policy Tagging Enforcement]
    B --> E[FinOps Cost Optimization Report]
```

## Repository Structure

```text
azure-finops-observability-automation/
├── runbooks/
│   ├── Check-UnusedResources.ps1   # Detect unattached disks & idle public IPs
│   └── AzMonitor-AlertAudit.py     # Audit Azure Monitor alert coverage
├── policies/
│   └── enforce-tagging.json        # Azure Policy requiring Environment & Owner tags
├── .gitignore
├── LICENSE
└── README.md
```

## Quick Start

```powershell
.\runbooks\Check-UnusedResources.ps1
python3 runbooks/AzMonitor-AlertAudit.py
```
