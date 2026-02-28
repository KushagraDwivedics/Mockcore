# Mockcore
– Linux systemd Service Lifecycle Implementation

## Overview

Mockcore is a practical Linux infrastructure project that demonstrates the complete lifecycle management of a custom background service using systemd.

The project simulates a long-running application written in Bash and managed through systemd with production-style behaviors including:

- Automatic startup at system boot
- Process supervision
- Automatic restart on failure
- Log monitoring and debugging
- Service lifecycle control via systemctl

This implementation mirrors how real-world backend services, monitoring agents, and infrastructure components are managed on Linux systems.

---

## Objectives

The primary goal of this project is to develop hands-on understanding of:

- systemd unit file structure
- Service registration and activation
- Restart policies and self-healing behavior
- Boot-time service configuration
- Journald-based log inspection
- Linux execution format and permission handling

---

## Architecture

User → systemctl → systemd → mock.service → mock.sh → Logging

### Execution Flow

1. systemd loads unit files during boot.
2. mock.service is activated via multi-user.target.
3. systemd executes the Bash script defined in ExecStart.
4. The script runs continuously in the background.
5. If the process exits unexpectedly, systemd restarts it automatically.
6. Logs are accessible via journalctl or log file monitoring.

---

## Project Structure

mockcore/
├── README.md
├── scripts/
│ └── mock.sh
└── systemd/
└── mock.service

## Bash Application

**Location:** `scripts/mock.sh`

This script simulates a long-running background service by writing timestamped log entries every 10 seconds.


## systemd Service Configuration

**Location:** `systemd/mock.service`

The service unit defines how systemd manages the script, including:

- Execution method
- Restart behavior
- Boot-time activation
- User context


### Key Directives

- `Type=simple` – Runs in the foreground
- `ExecStart` – Absolute path to the script
- `Restart=always` – Automatically restarts on failure
- `RestartSec=5` – Delay before restart
- `WantedBy=multi-user.target` – Enables boot activation


## Service Lifecycle

1. systemd loads the unit file.
2. The service starts during system boot (if enabled).
3. The Bash script runs in the background.
4. If the process exits unexpectedly, systemd restarts it.
5. Logs can be inspected using journalctl or log file monitoring.


## Installation (Ubuntu)

1. Clone the repository:

```bash
git clone https://github.com/kushagradwivedics/Mockcore.git
cd mockcore

Copy the service file: sudo cp systemd/mock.service /etc/systemd/system/
Reload systemd: sudo systemctl daemon-reload
Start the service: sudo systemctl start mock
Enable boot startup: sudo systemctl enable mock

## Service Management Commands

```bash
sudo systemctl start mock
sudo systemctl stop mock
sudo systemctl restart mock
sudo systemctl status mock
sudo systemctl enable mock
sudo systemctl disable mock


## Log Monitoring & Debugging

View file logs:

```bash
sudo tail -f /var/log/mock-service.log

View systemd logs: sudo journalctl -u mock -f
Check recent log:  sudo journalctl -u mock --no-pager -n 20



---

## Failure Simulation (Self-Healing Test) & Restart Policy

To test automatic restart behavior:

```bash
sudo pkill -f mock.sh


---

## Challenges Encountered

During implementation, several issues were identified and resolved:

- 203/EXEC error caused by missing shebang (`#!/bin/bash`)
- Incorrect spacing in systemd key-value syntax
- Permission issues writing to `/var/log`
- Exec format error due to improper script header
- Necessity of running `systemctl daemon-reload` after modifying unit files

These debugging steps improved understanding of Linux execution rules and systemd behavior.


## Real-World Relevance

The same systemd principles demonstrated in this project are used to manage:

- Web servers (Nginx, Apache)
- Databases (MySQL, PostgreSQL)
- Backend APIs
- Monitoring agents
- Production microservices



## Tested Environment

- Ubuntu 22.04 LTS
- systemd
- Bash
- Native Linux environment
