
# Linux Server Automation Using Bash Scripting

## Project Overview

This project automates common Linux server administration
tasks using Bash scripting.

## Technologies Used

- Ubuntu Linux
- Bash Scripting
- Cron Jobs
- tar and gzip
- Linux Commands
- Git and GitHub

## Features

1. Automatic Server Backup
2. Automatic Log Cleanup
3. Disk Usage Monitoring
4. Backup Retention
5. Centralized Automation Logging
6. Scheduled Execution using Cron

## Project Structure

linux-server-automation/
- scripts/
  - backup.sh
  - log_cleanup.sh
  - disk_monitor.sh
  - run_all.sh
- config/
  - config.sh
- student-app/
- backups/
- logs/
- README.md

## Installation

Clone the repository:

git clone YOUR_GITHUB_REPOSITORY_URL

Navigate to the project:

cd linux-server-automation

Give execution permissions:

chmod +x scripts/*.sh

## Run the Complete Project

bash scripts/run_all.sh

## Run Individual Scripts

bash scripts/backup.sh

bash scripts/log_cleanup.sh

bash scripts/disk_monitor.sh

## Configure Cron Jobs

crontab -e

## Author

Kamaleshpandi

## Project Purpose

To demonstrate Linux administration,
Bash scripting, task scheduling,
backup management and disk monitoring
for DevOps engineering.
