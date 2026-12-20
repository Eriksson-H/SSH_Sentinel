---
name: test-verification
description: Verify SSH Sentinel functionality, test results and compliance with issue acceptance criteria.
---

# Test Verification

## Purpose

Perform structured testing and verification of proposed
changes before creating a pull request.

Ensure that implemented functionality meets the
requirements defined in the relevant GitHub issue.

## When to Use

- Before creating a pull request.
- When adding new functionality.
- When fixing bugs.
- When modifying existing functionality.
- When updating documentation or configuration files.

## Verification Procedure

### 1. Identify Requirements

- Read AGENTS.md and VISION.md.
- Review the relevant GitHub issue.
- Identify all acceptance criteria.
- Identify changed files using git diff.
- Determine which tests are applicable.

### 2. Syntax and Code Quality

When Bash scripts are present:

- Verify syntax using bash -n.
- Run ShellCheck.
- Review warnings and errors.
- Verify compliance with coding standards.

Example commands:

```bash
bash -n ssh-sentinel.sh
shellcheck ssh-sentinel.sh
```

### 3. Functional Testing

When applicable, verify that the script:

- Reads valid SSH log files.
- Identifies failed authentication attempts.
- Extracts IP addresses correctly.
- Counts failed attempts per IP address.
- Excludes successful authentication attempts.
- Applies the configured threshold correctly.
- Displays expected results.
- Supports --help and --version.

### 4. Input Validation

Test relevant input scenarios:

- Missing arguments.
- Non-existing files.
- Empty log files.
- Invalid threshold values.
- Negative threshold values.
- Unreadable files.
- Unexpected log formats.

Verify that errors are handled in a controlled manner.

### 5. Boundary Testing

When testing thresholds, verify values:

- Below the threshold.
- Equal to the threshold.
- Above the threshold.

Confirm that the results match the documented behavior.

### 6. Documentation and Configuration

When applicable:

- Verify Markdown formatting.
- Check internal documentation links.
- Verify that usage examples match implemented functionality.
- Verify .gitignore rules using git check-ignore.
- Check that documentation reflects the current project status.

### 7. Acceptance Criteria

Compare the actual results against each acceptance
criterion defined in the GitHub issue.

Document any missing functionality, unexpected behavior
or incomplete verification.

## Test Data

- Use synthetic SSH authentication logs.
- Never use real credentials or sensitive log data.
- Define expected results before executing tests.
- Avoid modifying original input files.

## Expected Output

Provide a structured verification report containing:

- Related issue.
- Files reviewed.
- Tests performed.
- Expected results.
- Actual results.
- Failed or incomplete tests.
- Acceptance criteria status.
- Overall verification result.

Use the following test result classifications:

- PASS – Actual result matches expected result.
- FAIL – Actual result differs from expected result.
- N/A – Test is not applicable.
- INCOMPLETE – Test could not be completed.

Explain why any test is marked N/A or INCOMPLETE.

## Restrictions

- Do not modify project source files during verification.
- Do not execute untrusted code.
- Never fabricate test results.
- Never report unperformed tests as successful.
- Report all failed tests.
- Require human verification before merging.
