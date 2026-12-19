# Bash Automation Lab

A hands-on collection of Bash scripting and Linux automation projects.

## About This Repository

This repository is my practical learning journey into Linux administration and Bash scripting, with a focus on developing skills relevant to DevOps engineering.

Instead of learning commands in isolation, I am building scripts that automate real Linux tasks, experimenting with them, and documenting my findings.

## Project 01: Linux System Information Report

**Script:** `system_report.sh`

### What it does

The script automatically collects and displays basic Linux system information, including:

- Hostname
- Current date and time
- System uptime
- Disk usage
- Memory information

### Technologies and Concepts

- Bash scripting
- Linux command-line utilities
- Linux filesystem and `/proc`
- File permissions
- AWK text processing

### Environments

The script is being tested in:

- Ubuntu on Windows Subsystem for Linux (WSL)
- Ubuntu Docker container

## Learning Objectives

- Develop practical Bash scripting skills.
- Understand Linux system administration.
- Automate repetitive tasks.
- Experiment with Linux environments.
- Build a foundation for DevOps engineering.

## Project 02: Internet Journey

**Script:** `internet_journey.sh`

### What it does

The script demonstrates how a Linux system communicates with a website by performing a series of networking operations.

It accepts a website URL and explores different stages of network communication, including:

- URL analysis to identify the protocol, hostname, and port.
- Retrieving basic Linux system and network information.
- DNS resolution to obtain the IP address associated with a hostname.
- Network routing to examine how the Linux kernel determines the route to a destination.
- TCP connectivity testing to check whether a remote server accepts connections on a specified port.
- TLS handshake inspection for HTTPS connections.
- HTTP communication using cURL to retrieve response headers and connection statistics.

### Technologies and Concepts

- Bash scripting
- Linux networking utilities
- DNS and hostname resolution
- IP addressing and network routing
- TCP connectivity and port numbers
- HTTP and HTTPS
- TLS handshake and encryption
- Client-server communication
- Linux kernel networking
- Command substitution and exit codes
- Conditional statements and functions

### Tools Used

- `getent`
- `ip`
- `nc` (Netcat)
- `openssl`
- `curl`
- `awk`
- `hostname`
- `whoami`

### Environments

The script is tested in:

- Ubuntu on Windows Subsystem for Linux (WSL)
- Ubuntu Docker container

### Learning Objectives

- Understand how a Linux system communicates with remote servers.
- Explore the different stages involved in accessing a website.
- Develop practical knowledge of DNS, TCP, TLS, HTTP, and IP routing.
- Understand and experiment with Linux networking utilities.
- Strengthen Bash scripting and troubleshooting skills.
- Connect theoretical networking concepts with practical Linux operations.
- Build a foundation for networking and DevOps engineering.

### Limitations

- Supports basic HTTP and HTTPS URL formats, not every possible URL structure.
- DNS resolution relies on the system's name resolution mechanism.
- Routing information is limited to the local Linux kernel's routing decision.
- TCP testing checks connectivity but does not inspect individual packets.
- TLS inspection provides a basic connection summary rather than an exhaustive certificate analysis.
- Does not capture network traffic or trace the complete path between the client and server.

**Note:** This is an educational networking exploration tool, not a production-grade network diagnostic application.
