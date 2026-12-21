# SSH Sentinel

**SSH Security Log Analyzer**

A Bash-based cybersecurity project developed as part of
the Applied Script course (CS26) at Frans Schartaus
Business Institute.

> Project status: Functional MVP – Under development
>
> Version: 0.1.0

## Purpose

SSH Sentinel automates the analysis of SSH authentication
logs to help identify potentially suspicious login activity.

The script extracts and validates source IPv4 addresses,
counts failed SSH password authentication attempts and
displays the results in descending order.

The purpose is to reduce manual log analysis and support
security investigations.

## Implemented Features

- Analyze local SSH authentication logs.
- Identify failed SSH password authentication attempts.
- Support attempts involving invalid usernames.
- Exclude successful authentication attempts.
- Extract and validate IPv4 addresses.
- Count and sort failed attempts per IPv4 address.
- Validate file existence and read permissions.
- Handle empty log files.
- Verify operating system and required dependencies.
- Provide error messages and meaningful exit codes.
- Display analysis results in the terminal.
- Support help, version and examples options.

## Planned Features

- Configurable detection thresholds.
- Identification of potential brute-force attempts.
- Security warnings.
- Extended analysis statistics.

## Flowchart

```mermaid
flowchart TD
    A([Start]) --> B[Check dependencies and operating system]
    B --> C{Environment valid?}
    C -->|No| D[Display error]
    D --> E([Exit 1])
    C -->|Yes| F{Exactly one argument?}
    F -->|No| G[Display usage error]
    G --> H([Exit 2])
    F -->|Yes| I{Argument type}
    I -->|Help, version or examples| J[Display information]
    J --> K([Exit 0])
    I -->|Unknown option| G
    I -->|File path| L[Validate log file]
    L --> M{File valid?}
    M -->|No| D
    M -->|Yes| N[Filter failed SSH password attempts]
    N --> O[Extract and validate IPv4 addresses]
    O --> P[Sort and count attempts]
    P --> Q{Analysis successful?}
    Q -->|No| D
    Q -->|Yes| R{Matching attempts found?}
    R -->|No| S[Display no matches message]
    R -->|Yes| T[Display analysis results]
    S --> K
    T --> K
```

## System Requirements

- Linux operating system
- Bash
- uname
- awk
- sort
- uniq
- Read permissions for the specified log file

The script checks required dependencies at startup.

## Installation

Clone the repository.

```bash
git clone https://github.com/Wilhelm-Lundberg/SSH_Sentinel.git
```

Navigate to the project directory.

```bash
cd SSH_Sentinel
```

Make the script executable if necessary.

```bash
chmod +x ssh-sentinel.sh
```

## Usage

Analyze the included synthetic SSH authentication log.

```bash
./ssh-sentinel.sh tests/test-auth.log
```

Analyze a local authentication log, provided that the
current user has read permissions.

```bash
./ssh-sentinel.sh /var/log/auth.log
```

Display help information.

```bash
./ssh-sentinel.sh --help
```

Display the current version.

```bash
./ssh-sentinel.sh --version
```
Display usage examples.

```bash
./ssh-sentinel.sh --examples
```
## Command-Line Arguments

The script accepts exactly one argument.

| Argument | Description |
|----------|-------------|
| `<logfile>` | Path to an SSH authentication log |
| `--help` | Display usage instructions |
| `--version` | Display the script version |
| `--examples` | Display usage examples without running them |

## Example Output

The included synthetic test log contains 15 authentication
events, including 12 failed password attempts and three
successful authentication attempts.

```text
Failed SSH login attempts by IPv4 address:

      7 192.0.2.10
      3 192.0.2.20
      1 192.0.2.60
      1 192.0.2.50
```

The first column represents the number of failed password
attempts. The second column represents the source IPv4
address.

## Screenshot

The following screenshot demonstrates the current version
of SSH Sentinel, including command-line options and analysis
of the synthetic authentication log.

![SSH Sentinel MVP – Terminal demonstration](docs/screenshots/ssh-sentinel-mvp.png)

## Supported Log Format

SSH Sentinel supports SSH password authentication failures
in the following format.

```text
Dec 20 10:00:01 kali sshd[1001]: Failed password for root from 192.0.2.10 port 50001 ssh2
```

Attempts involving invalid usernames are also supported.

```text
Dec 20 10:00:15 kali sshd[1005]: Failed password for invalid user test from 192.0.2.10 port 50005 ssh2
```

The parser recognizes both `sshd` and `sshd-session`
process names.

## IPv4 Validation

Extracted IPv4 addresses are validated before counting.

The validation requires:

- Exactly four octets.
- Decimal digits only.
- Each octet between 0 and 255.
- No leading zeros in multi-digit octets.

Invalid addresses are excluded from the analysis.

## Exit Codes

| Exit code | Description |
|-----------|-------------|
| 0 | Successful execution, including no matching entries |
| 1 | Environment, file validation or analysis error |
| 2 | Invalid command-line usage |

Error messages are written to standard error (stderr).
Normal output is written to standard output (stdout).

## Testing

Synthetic authentication logs are used during development
to avoid exposing sensitive information.

The included test log can be found in
[tests/test-auth.log](tests/test-auth.log).

Run Bash syntax validation.

```bash
bash -n ssh-sentinel.sh
```

Run static code analysis with ShellCheck.

```bash
shellcheck ssh-sentinel.sh
```

Run the functional test.

```bash
./ssh-sentinel.sh tests/test-auth.log
```

The expected result is 12 failed authentication attempts
across four unique IPv4 addresses.

Additional manual testing includes:

- Missing and empty log files.
- Unreadable log files.
- Invalid command-line arguments.
- Malformed log entries.
- Invalid IPv4 addresses.
- IPv4 boundary values.
- Successful authentication attempts only.
- File paths containing spaces.
- Mixed valid and malformed log entries.

## Automated Security Checks

GitHub Actions runs automated checks on pull requests.

| Tool | Purpose |
|------|---------|
| ShellCheck | Static analysis of Bash scripts |
| Gitleaks | Detection of potential exposed secrets |
| zizmor | Security analysis of GitHub Actions workflows |

The workflow also performs Bash syntax validation.

See [Security checks](.github/workflows/security.yml).

## Known Limitations

- Only IPv4 addresses are currently supported.
- IPv6 addresses are excluded from the analysis.
- The parser requires a supported SSH log format.
- Only failed password authentication attempts are counted.
- The entire supplied log file is analyzed.
- Configurable detection thresholds are not yet implemented.
- Real-time monitoring is not supported.

## Security Considerations

- Authentication logs may contain sensitive information.
- Real authentication logs must never be committed.
- Synthetic log files are used during development.
- The script operates in read-only mode.
- Original log files are not modified.
- No authentication data is sent to external services.
- The script does not automatically block IP addresses.

Repeated failed login attempts may indicate suspicious
activity and require further investigation.

A high number of failed attempts alone does not confirm
that a brute-force attack has occurred.

## Project Documentation

- [Project Vision](VISION.md)
- [AI Agent Guidelines](AGENTS.md)
- [Security Review Skill](skills/security-review/SKILL.md)
- [Test Verification Skill](skills/test-verification/SKILL.md)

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
