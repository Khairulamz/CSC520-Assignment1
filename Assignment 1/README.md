# CSC520 Assignment 1 - Linux Commands

## Student Information

- **Name:** Muhammad Khairul Amzar
- **Matric Number:** 2026117565
- **Group:** CSC230C1
- **Course:** CSC520 Principle of Operating System

---

## Project Description

This repository contains the work completed for CSC520 Assignment 1. The assignment demonstrates Linux command-line usage, system administration, file management, permissions, and Bash scripting.

---

## Objectives

The objectives of this assignment are:

- Learn basic Linux command-line operations.
- Practice file and directory management.
- Collect and analyze system information.
- Understand Linux permissions and ownership.
- Develop Bash scripting skills.
- Automate file management tasks using shell scripts.

---

## Folder Structure

```
CSC520-Assignment1
│
├── scripts
├── report
└── README.md
```

---

## Scripts

### system_info.sh

Displays:

- Welcome message
- Current date and time
- Disk usage
- Memory usage
- Top 5 running processes
- Saves output into a log file

---

### file_organizer.sh

- Creates Documents, Images and Others folders
- Organizes files according to extension
- Prints a summary

---

### create_student_folders.sh

- Reads student_list.txt
- Creates student_submissions folder
- Creates Group folders
- Creates Matric Number folders
- Generates folder_creation.log
- Prints summary information

---

## Requirements

Ubuntu Linux

Packages installed:

- tree
- git
- curl
- wget
- htop
- neofetch

---

## How to Run

```bash
chmod +x system_info.sh
./system_info.sh
```

```bash
chmod +x file_organizer.sh
./file_organizer.sh
```

```bash
chmod +x create_student_folders.sh
./create_student_folders.sh
```

---

## Author

**Muhammad Khairul Amzar**

Matric Number: 2026117565

Group: CSC230C1

Faculty of Computer and Mathematical Sciences

CSC520 – Principle of Operating System

