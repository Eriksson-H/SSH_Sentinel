---
name: security-review
description: Review SSH Sentinel changes for security risks, unsafe Bash practices and sensitive information.
---

# Security Review

## Purpose

Perform a structured security review of proposed changes
before they are merged into the main branch.

## When to Use

- Before creating a pull request.
- When modifying Bash scripts.
- When changing configuration files.
- When adding test data or documentation.

## Review Procedure

### 1. Identify Changes

- Read AGENTS.md and VISION.md.
- Review the relevant GitHub issue.
- Identify changed files using git diff.
- Review the scope of the proposed changes.

### 2. Sensitive Information

Check for:

- Passwords and credentials.
- API keys and access tokens.
- Private SSH keys.
- Real authentication logs.
- Sensitive system information.
- Missing or incorrect .gitignore rules.

### 3. Bash Security

When Bash scripts are present, review:

- Input validation.
- Variable quoting.
- Unsafe command execution.
- Unnecessary root privileges.
- File permissions and file handling.
- Error handling and exit codes.
- Potential command injection risks.

Run ShellCheck on the relevant Bash scripts
when the tool is available.

### 4. Project Compliance

Verify that changes follow the security guidelines
defined in AGENTS.md.

Confirm that the script does not:

- Modify original authentication logs.
- Change system configurations.
- Automatically block IP addresses.
- Send sensitive information to external services.

### 5. Risk Classification

Classify each finding using the following levels:

| Severity | Description |
|----------|-------------|
| High | Significant security risk |
| Medium | Potential security weakness |
| Low | Minor security improvement |
| Informational | Observation or recommendation |

## Expected Output

Provide a structured report containing:

- Files reviewed.
- Checks performed.
- Security findings and severity.
- Recommended improvements.
- Checks that could not be completed.
- Overall review result.

Use one of the following review results:

- PASS – No unresolved security findings.
- FAIL – Security findings require correction.
- INCOMPLETE – Required checks could not be performed.

Mark irrelevant checks as N/A and explain why.

## Restrictions

- Do not modify files during the review.
- Do not expose sensitive information in reports.
- Do not execute untrusted code.
- Never claim that an unperformed check has passed.
- Require human review before merging.
