# Log Analysis Pipeline with Text Processing

## 1. Project Overview

The Log Analysis Pipeline is a Linux-based log processing and analysis
system developed using Bash Shell Scripting.

It processes web server access logs and extracts useful information
about client IP addresses, HTTP status codes, errors, and server
response times.

The project automates log analysis through Linux text-processing
utilities and generates structured CSV reports.

## 2. Project Objectives

- Analyze Apache/Nginx-style access logs.
- Identify the most active IP addresses.
- Calculate HTTP error statistics and error rates.
- Categorize server response times.
- Validate log entries before analysis.
- Generate structured CSV reports.
- Automate all analysis tasks through one master script.

## 3. Technologies Used

- Bash / Shell Scripting
- Linux (Ubuntu through WSL)
- AWK
- GREP
- SED
- SORT
- UNIQ
- Linux Pipelines
- CSV File Processing
- Git and GitHub

## 4. Project Features

### A. Log Validation

Checks whether the access log exists, is non-empty, and contains
entries matching the expected log format.

### B. Top IP Address Analysis

Extracts client IP addresses and counts how many requests each
address has generated.

Uses AWK, SORT, and UNIQ.

### C. HTTP Error Analysis

Analyzes HTTP status codes and calculates:

- Total requests
- Successful requests (2xx)
- Client errors (4xx)
- Server errors (5xx)
- Total errors
- Overall error rate

### D. Response Time Analysis

Groups requests into four response-time categories:

- Fast: 0–200 ms
- Moderate: 201–500 ms
- Slow: 501–1000 ms
- Very Slow: Above 1000 ms

### E. CSV Report Generation

Generates individual CSV reports and a combined final report.

### F. Automated Pipeline

The main.sh script executes all analysis modules in sequence.

## 5. Project Directory Structure

```text
Log-Analysis-Pipeline/
├── docs/
│   └── screenshots/
├── logs/
│   └── access.log
├── output/
│   ├── top_ips.csv
│   ├── error_summary.csv
│   ├── response_times.csv
│   └── final_report.csv
├── scripts/
│   ├── top_ips.sh
│   ├── error_analysis.sh
│   ├── response_time.sh
│   ├── validate_logs.sh
│   └── generate_report.sh
├── main.sh
└── README.md
