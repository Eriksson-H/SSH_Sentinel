# SSH Sentinel

**SSH Security Log Analyzer**

A Bash-based cybersecurity project developed as part of
the Applied Script course (CS26) at Frans Schartaus
Business Institute.

> Project status: Under development

## Purpose

SSH Sentinel is designed to automate the analysis of SSH
authentication logs and identify potentially suspicious
login activity.

The script will analyze failed login attempts, count
occurrences per IP address and flag addresses that reach
a configurable threshold.

The purpose is to reduce manual log analysis and support
security investigations.

## Planned Features

- Analyze SSH authentication logs.
- Identify failed login attempts.
- Extract and count IP addresses.
- Detect potential brute-force attempts.
- Support configurable thresholds.
- Validate user input and system dependencies.
- Provide clear error messages and exit codes.
- Display analysis results in the terminal.

## Flowchart

```mermaid
flowchart TD
    A([Start]) --> B[Check system dependencies]
    B --> C{Dependencies available?}
    C -->|No| D[Display error message]
    D --> E([Exit with error code])
    C -->|Yes| F[Read log file and threshold]
    F --> G{Valid input?}
    G -->|No| D
    G -->|Yes| H[Filter failed SSH logins]
    H --> I[Extract IP addresses]
    I --> J[Sort and count attempts per IP]
    J --> K[Compare counts against threshold]
    K --> L[Flag suspicious IP addresses]
    L --> M[Display analysis results]
    M --> N([End])
```

## Planned System Requirements

- Linux operating system
- Bash
- awk
- sort
- uniq
- Read permissions for the specified log file

## Installation

Clone the repository:

```bash
git clone https://github.com/Wilhelm-Lundberg/SSH_Sentinel.git
```

Navigate to the project directory:

```bash
cd SSH_Sentinel
```

## Planned Usage

The following commands describe the intended interface
and will be available once the script is implemented.

Make the script executable:

```bash
chmod +x ssh-sentinel.sh
```

Analyze a synthetic SSH log file:

```bash
./ssh-sentinel.sh tests/test-auth.log
```

Specify a custom threshold:

```bash
./ssh-sentinel.sh tests/test-auth.log 10
```

## Planned Command-Line Options

| Option | Description |
|--------|-------------|
| `--help` | Display usage instructions |
| `--version` | Display script version |
| `LOGFILE` | Path to the SSH authentication log |
| `THRESHOLD` | Optional failed login threshold |

The planned default threshold is 10 failed login attempts
per IP address across the entire log file.

## Screenshot

A screenshot demonstrating the script will be added
once the MVP has been implemented and tested.

## Security Considerations

- Authentication logs may contain sensitive information.
- Real authentication logs must never be committed.
- Synthetic log files are used during development.
- The script will operate in read-only mode.
- Flagged IP addresses require further investigation.

A threshold violation alone does not confirm that a
brute-force attack has occurred.

## Project Documentation

- [Project Vision](VISION.md)
- [AI Agent Guidelines](AGENTS.md)

## Development

This project uses GitHub Issues, feature branches,
pull requests and peer review.

AI-assisted development is documented through GitHub
Issues and pull requests.

All AI-generated changes are subject to human review
and verification.

## Author

Wilhelm Lundberg

IT and Cybersecurity Specialist Student – CS26
