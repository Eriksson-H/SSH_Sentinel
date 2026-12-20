# SSH Sentinel – Project Vision

## Vision

SSH Sentinel aims to provide a simple and lightweight
security tool for analyzing SSH authentication logs
in a Linux environment.

The goal is to help system administrators and cybersecurity
analysts identify suspicious login activity and potential
brute-force attempts.

## Problem Statement

Manually reviewing large authentication log files can be
time-consuming and repetitive.

Repeated failed login attempts may indicate unauthorized
access attempts that require further investigation.

SSH Sentinel aims to automate this analysis and present
the results in a clear and understandable format.

## Project Goals

- Automate SSH authentication log analysis.
- Identify failed SSH login attempts.
- Count failed login attempts per IP address.
- Flag IP addresses that reach a configurable threshold.
- Present clear statistics and security warnings.
- Maintain simple, readable and well-documented Bash code.

## Scope

The initial version of SSH Sentinel will:

- Run in a Linux environment using Bash.
- Analyze local SSH authentication log files.
- Use standard Linux command-line utilities.
- Operate in read-only mode.
- Use synthetic log files during development and testing.

The initial version will not perform:

- Automatic IP blocking.
- Real-time log monitoring.
- External API requests.
- System configuration changes.

## Future Development

Potential future improvements include:

- Exporting reports to TXT and CSV files.
- Identifying login attempts targeting the root account.
- Analyzing successful and failed login attempts.
- Supporting configurable time intervals.
- Supporting systemd journal logs.
- Integrating threat intelligence services.

## Security Principles

- Protect sensitive log data.
- Avoid unnecessary privileges.
- Never store credentials in the repository.
- Require human verification of suspicious activity.

## Long-Term Goal

Develop a reliable and easy-to-use security analysis tool
that supports incident investigation while remaining
accessible to users with basic Linux knowledge.
