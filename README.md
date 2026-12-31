# csc4726-final-2312202
CSC 4726 Mini Office Server

# CSC 4726 Final Project: Mini Office Server

## Student Information

- Name: Khuzaimah Khan
- Registration Number: 2312202
- Section: C
- N: 202
- Course: CSC 4726 - Systems and Network Administration

## Project Overview

This project implements a small office server using Ubuntu WSL2.
It contains two teams: Sales and HR. Each team has its own Linux group, two users, and a shared directory. The project also implements compressed backups and automatic nightly backups using cron.

## Groups and Users

### Sales Team
- Group: sales202
- User 1: ali202
- User 2: sara202
- Shared Directory: /srv/sales202

### HR Team
- Group: hr202
- User 1: omar202
- User 2: zara202
- Shared Directory: /srv/hr202

### Backup Directory
- /srv/backups

## Scripts

### 1. setup.sh

This script creates the Sales and HR groups, four users with home directories, and their team directories. It also configures directory ownership and permissions and creates a private backup directory.
Command:
```bash
sudo ./setup.sh 202
```
The script can safely be executed multiple times.

### 2. backup.sh

This script creates a compressed tar.gz backup of the specified team directory. The backup is stored in /srv/backups with the current date in its filename.
Command for Sales:

```bash
sudo ./backup.sh sales202
```
Command for HR:

```bash
sudo ./backup.sh hr202
```

## Cron Configuration

The following jobs are configured in root's crontab:

```text
30 2 * * * /bin/bash /home/khuzaimah/csc4726-final-2312202/backup.sh sales202
30 2 * * * /bin/bash /home/khuzaimah/csc4726-final-2312202/backup.sh hr202
```
Both teams are backed up every day at 2:30 AM.

## File Restoration

The project demonstrates restoration of a deleted sales team file using the compressed backup created by backup.sh.
The restored file contains:

- sales target 100
- checked by sara

## Improvements for a Real Office Server

1. I would follow the 3-2-1 backup rule by keeping three copies of data on two different storage types, with one copy stored offsite.
2. I would encrypt backups to protect confidential office information.
3. I would regularly test backup restoration to ensure that files can be recovered.
4. I would monitor backup jobs and configure notifications for backup failures.

## Proof Files

The proof directory contains:

- accounts.txt
- access.txt
- backup.txt
- cron.txt
- restore.txt
