# AGENTS.md

## Project Overview

SSH Sentinel is a Bash-based security tool for analyzing
SSH authentication logs in a Linux environment.

The project focuses on detecting suspicious login activity
and potential brute-force attempts.

Read VISION.md before making changes to the project.

## Project Structure

The intended repository structure includes:

- ssh-sentinel.sh – Main Bash script.
- tests/ – Synthetic log files and automated tests.
- skills/ – Reusable AI agent skills.
- docs/ – Documentation and screenshots.
- README.md – Installation and usage instructions.
- VISION.md – Project goals and future development.
- AGENTS.md – Instructions for AI agents.

## Coding Standards

- Use Bash as the primary programming language.
- Write code and comments in English.
- Use four spaces for indentation.
- Use descriptive variable and function names.
- Quote variables where appropriate.
- Prefer simple and readable solutions.
- Avoid unnecessary dependencies.
- Explain complex commands and regular expressions.
- Use meaningful exit codes and error messages.

## Security Guidelines

- Never commit passwords, API keys or credentials.
- Never commit real authentication logs.
- Use synthetic log data for testing.
- Do not modify the original log files.
- Do not modify system configurations.
- Do not implement automatic IP blocking.
- Avoid unnecessary root privileges.
- Never execute untrusted input as shell commands.

## Development Workflow

- Work on a separate branch.
- Reference the relevant GitHub issue.
- Make small and descriptive commits.
- Do not push directly to the main branch.
- Submit changes through pull requests.
- Document AI-assisted changes.
- Require human review before merging.

## Testing Requirements

When working with Bash scripts:

- Verify Bash syntax using bash -n.
- Perform static code analysis using ShellCheck.
- Test valid and invalid input.
- Verify error handling and exit codes.
- Test using synthetic SSH log files.
- Document test results in the pull request.

## Agent Skills

Two reusable agent skills are planned:

### Security Review

Location: skills/security-review/SKILL.md

Purpose:
- Identify potential security issues.
- Review input validation and error handling.
- Check for unsafe Bash practices.
- Verify compliance with security guidelines.

### Test Verification

Location: skills/test-verification/SKILL.md

Purpose:
- Verify script functionality.
- Test expected and unexpected input.
- Validate exit codes and output.
- Compare results with acceptance criteria.

## Human-in-the-Loop

All AI-generated changes must be reviewed by a human
before being merged into the main branch.

The developer must:

- Understand the proposed changes.
- Review generated code and documentation.
- Verify functionality through testing.
- Approve or reject proposed changes.
- Document AI usage and verification results.

AI agents must clearly report any failed or incomplete
tests and must never claim that untested code has passed.
