# DevSecOps Assignment (2026)

This repository contains all deliverables for **Assignment 1** and **Assignment 2** from `Assignment-SecAndDevOps-2026.pdf`.

## Repository Structure

```text
.
├── .github/
│   └── workflows/
│       └── build.yml          # GitHub Actions CI: builds Docker image & checks /health
├── assignment-1/
│   ├── sysinfo.sh             # System info script (with dated log output)
│   ├── log_report.sh          # Access log analyzer script
│   ├── sample.log             # Sample access log for testing log_report.sh
│   └── README.md              # Usage instructions, sample output, and cron setup
├── assignment-2/
│   ├── app.py                 # Flask application
│   ├── requirements.txt       # Python dependencies
│   ├── Dockerfile             # Container definition (non-root user, port 5000)
│   ├── .dockerignore          # Build context exclusions
│   └── README.md              # Docker run instructions & Task 4 bug analysis
└── README.md
```

## Quick Links
- [Assignment 1: Linux Shell Scripting and Git](./assignment-1/README.md)
- [Assignment 2: Dockerize a Small App with a Basic CI Check](./assignment-2/README.md)
