# Linux System Monitoring Toolkit (Bash)

## Overview
This project is a beginner-friendly Linux system monitoring toolkit built using **Bash scripting**.
It monitors CPU, memory, disk usage, and service health, and logs results with timestamps.

This project was built from scratch as part of my DevOps learning journey, focusing on Linux fundamentals and defensive scripting practices.

---

## Features
- CPU usage monitoring (WSL-safe, defensive parsing)
- Memory usage monitoring
- Disk usage monitoring
- Service health checks
- Centralized configuration
- Centralized logging
- Master script to run all checks

---

## Project Structure

```
linux-system-monitoring-toolkit/
├── cpu_check.sh
├── memory_check.sh
├── disk_check.sh
├── service_check.sh
├── run_all_checks.sh
├── config.env
├── .gitignore
└── README.md
```

---

## Prerequisites
- Linux system (Ubuntu preferred)
- Bash shell
- Basic Linux command-line knowledge

---

## Configuration
All thresholds and settings are defined in `config.env`.

Example:
```bash
CPU_THRESHOLD=80
MEMORY_THRESHOLD=75
DISK_THRESHOLD=85
SERVICES="cron ssh"
```

---

## Usage

Make scripts executable:

```bash
chmod +x *.sh
```

Run all system checks:

```bash
./run_all_checks.sh
```

View logs:

```bash
cat monitor.log
```

---

## Learning Outcomes

- Linux system monitoring
- Bash scripting fundamentals
- Defensive scripting practices
- Logging and automation
- Git and GitHub workflow

---

## Notes on WSL

When running on WSL, CPU metrics can occasionally return empty values.
This project handles such cases gracefully using defensive checks instead of failing.

---

## Future Improvements

- Dockerize the toolkit
- Run checks using cron
- Kubernetes CronJob integration
- CI/CD pipeline

---

## Author

Mohammed Shafiq M

---

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
