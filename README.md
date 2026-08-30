# Enterprise Log System

A comprehensive log processing, dataset analysis, and network diagnostics pipeline designed for enterprise system monitoring and insights generation.

## 📌 Project Overview

The **Enterprise Log System** provides automated bash and shell-based log aggregation, error pattern detection, financial metrics computation, and network diagnostic reporting. It processes raw web server logs (Nginx & Apache), system telemetry, and structured CSV datasets to output operational intelligence.

---

## 📁 Repository Structure

```
Enterprise-Log-System/
│
├── data/                             # Raw logs and input datasets
│   ├── Apache_2k.log                 # Sample Apache access log entries (2,000 lines)
│   ├── nginx_logs                    # Nginx web server traffic logs
│   ├── tips.csv                      # Transaction and tipping dataset
│   └── 2016-weather-data-seattle.csv # Weather telemetry dataset
│
├── scripts/                          # Processing & automation scripts
│   └── run_all.sh                    # Automated shell script for log & data analysis
│
├── outputs/                          # Generated analytical insights & metrics
│   ├── apache_top_ips.txt            # Top request sources for Apache logs
│   ├── nginx_top_ips.txt             # Top request sources for Nginx logs
│   ├── nginx_404_errors.txt          # Filtered 404 Not Found error logs
│   ├── apache_errors.txt             # Filtered Apache error entries
│   ├── revenue.txt                   # Computed total transaction revenue
│   ├── avg_tip.txt                   # Computed average tip amounts
│   ├── final_insights.txt            # Aggregated insights & traffic metrics
│   ├── peak_hours.txt                # System peak traffic hour breakdown
│   ├── suspicious_ips.txt            # Flagged suspicious IP addresses
│   ├── failure_count.txt             # Aggregated failure counts
│   ├── weather_summary.txt           # Weather metrics summary
│   ├── dns.txt                       # DNS resolution diagnostics
│   ├── ping.txt                      # Ping connectivity results
│   ├── trace.txt                     # Network traceroute diagnostics
│   ├── log_files.txt                 # Tracked log file manifests
│   ├── large_files.txt               # File size discovery logs
│   └── recent_files.txt              # Recently updated file tracks
│
└── reports/                          # Summary reports
    └── final_report.txt              # Executive summary of operational insights
```

---

## ⚙️ Features & Functionality

1. **Log Analysis & Error Detection**:
   - Parses Nginx and Apache web server access logs.
   - Extracts top requesting IP addresses and flags potential traffic anomalies.
   - Filters HTTP `404` errors and server failure patterns.

2. **Data & Revenue Processing**:
   - Computes total revenue and average tip metrics from financial transaction data (`tips.csv`).
   - Processes environmental telemetry (`2016-weather-data-seattle.csv`).

3. **Network Diagnostics & File Discovery**:
   - Monitors network health via `ping`, `dns`, and route tracing metrics.
   - Identifies large files and recently modified system logs.

4. **Automated Pipeline Execution**:
   - Includes `scripts/run_all.sh` for batch processing log files using POSIX utilities (`awk`, `grep`, `sort`, `uniq`).

---

## 🚀 Getting Started

### Prerequisites
- Bash environment (Linux / macOS / WSL or Git Bash on Windows)
- Standard Unix utilities: `awk`, `grep`, `sort`, `uniq`

### Running the Analysis Pipeline
Execute the automated analysis script from the root of the repository:

```bash
chmod +x scripts/run_all.sh
./scripts/run_all.sh
```

---

## 📄 License

Distributed under the MIT License. See `LICENSE` for more information.
