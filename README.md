# Platform Health Check Automation Toolkit

This project automates common daily checks performed by Platform Engineers, SREs, DevOps Engineers, and Cloud Engineers.

## What this project does

It automates manual checks such as:

- Disk usage
- Memory usage
- CPU-heavy processes
- Network/API health checks
- Log error scanning
- Docker container status
- Report generation

## Folder Structure

```text
platform-health-check-automation/
├── README.md
├── scripts/
│   ├── health-check.sh
│   ├── log-check.sh
│   └── docker-check.sh
├── python/
│   └── generate-report.py
├── reports/
├── logs/
│   └── sample-app.log
└── docs/
    └── commands-cheatsheet.md
How to run
1. Run the main health check
chmod +x scripts/health-check.sh
./scripts/health-check.sh
2. Run the log checker
chmod +x scripts/log-check.sh
./scripts/log-check.sh logs/sample-app.log
3. Run Docker check
chmod +x scripts/docker-check.sh
./scripts/docker-check.sh
4. Run Python report generator
python3 python/generate-report.py
Skills demonstrated
•	Linux troubleshooting
•	Bash scripting
•	Python automation
•	Docker basics
•	Log analysis
•	Report generation
•	Platform/SRE operational thinking
Future improvements
•	Add Kubernetes checks
•	Add email or Slack notifications
•	Add threshold alerts
•	Add GitHub Actions automation
•	Add AWS CloudWatch integration

---

Test everything

Run:

```bash
./scripts/health-check.sh
./scripts/log-check.sh logs/sample-app.log
./scripts/docker-check.sh
python3 python/generate-report.py
Check reports:
ls -la reports
cat reports/*
