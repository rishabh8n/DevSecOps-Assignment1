# Assignment 1: Linux Shell Scripting and Git

## Overview
This directory contains two Bash scripts demonstrating Linux system monitoring and web server log analysis:

1. `sysinfo.sh` — Prints system information (hostname, date/time, logged-in user, `/` disk usage, memory usage, and top 5 memory-consuming processes) and saves the output to a dated log file (`sysinfo_YYYY-MM-DD.log`).
2. `log_report.sh` — Analyzes an access log file passed as an argument and prints total requests, count of `404` errors, and the top 3 IP addresses.

---

## Setup

Make both scripts executable on Linux/macOS:

```bash
chmod +x sysinfo.sh log_report.sh
```

---

## Usage & Sample Output

### 1. `sysinfo.sh`

Run the script:

```bash
./sysinfo.sh
```

**Sample Output:**

```text
==========================================
         SYSTEM INFORMATION REPORT
==========================================
Hostname       : devops-vm
Date & Time    : 2026-11-26 22:55:00 UTC
Logged-in User : ubuntu

--- Logged-in Sessions ---
ubuntu   pts/0        2026-11-26 22:40 (192.168.1.50)

--- Disk Usage (/) ---
Filesystem      Size  Used Avail Use% Mounted on
/dev/sda1        50G   12G   36G  25% /

--- Memory Usage ---
               total        used        free      shared  buff/cache   available
Mem:           3.8Gi       620Mi       2.1Gi        12Mi       1.1Gi       3.0Gi
Swap:             0B          0B          0B

--- Top 5 Processes by Memory ---
USER         PID %MEM    VSZ   RSS TTY      STAT START   TIME COMMAND
mysql       1024  8.2 1254320 321456 ?     Ssl  10:00   0:45 /usr/sbin/mysqld
python3     2048  3.1 412000 121000 ?      S    11:20   0:12 python3 app.py
...
==========================================
Report saved to: /path/to/assignment-1/sysinfo_2026-11-26.log
```

#### Bonus: Hourly Cron Job
To run `sysinfo.sh` every hour, open your crontab (`crontab -e`) and add:

```cron
0 * * * * /absolute/path/to/assignment-1/sysinfo.sh
```

---

### 2. `log_report.sh`

Run the script with a log file (a `sample.log` is provided):

```bash
./log_report.sh sample.log
```

**Sample Output (with `sample.log`):**

```text
==========================================
             LOG FILE REPORT
==========================================
Log File       : sample.log
Total Requests : 12
404 Errors     : 3

Top 3 IP Addresses:
  192.168.1.10 (5 requests)
  192.168.1.15 (3 requests)
  10.0.0.5 (2 requests)
==========================================
```

**Usage Message (Bonus — when no file is provided):**

```bash
./log_report.sh
```

```text
Usage: ./log_report.sh <log_file>
Example: ./log_report.sh sample.log
```
