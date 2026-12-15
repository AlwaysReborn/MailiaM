# Security Policy for MailiaM

## Supported Versions

MailiaM provides security updates for the following release lines:

| Version | Supported          | End of Support |
| ------- | ------------------ | -------------- |
| Latest release | :white_check_mark: | TBD            |

Users are strongly encouraged to upgrade to the latest release for the best
security posture.

## Reporting a Vulnerability

We take the security of MailiaM seriously. If you believe you have found a
security vulnerability, please report it responsibly through coordinated
disclosure.

### How to Report

**Do not report security vulnerabilities through public GitHub issues,
discussions, or social media.**

Use one of these secure channels instead:

1. **GitHub Security Advisories** (preferred): Use the "Report a vulnerability"
   button in the Security tab of
   [github.com/AlwaysReborn/MailiaM](https://github.com/AlwaysReborn/MailiaM).
2. **Email**: `rezishon@duck.com`

### What to Include

**Required information:**
- Brief description of the vulnerability type
- Affected version(s) and components
- Steps to reproduce the issue
- Impact assessment (what could an attacker achieve?)

**Helpful additional details:**
- Full paths of affected source files
- Specific commit/branch where the issue exists
- Required configuration to reproduce
- Proof-of-concept code (if available)
- Suggested mitigation or fix

### Our Response Process

- **Initial acknowledgment**: within 24 hours
- **Detailed response**: within 72 hours
- **Status updates**: every 7 days until resolved
- **Resolution target**: 90 days for most issues

**What we'll do:**
1. Acknowledge your report and assign a tracking ID.
2. Assess the vulnerability and determine severity.
3. Develop and test a fix.
4. Coordinate the disclosure timeline with you.
5. Release a security update and publish an advisory.
6. Credit you in the advisory (if desired).

## Disclosure Policy

We follow responsible disclosure principles:

- **Coordinated disclosure**: we work with you to determine appropriate timing.
- **Typical timeline**: 90 days from report to public disclosure.
- **Early disclosure**: may occur if the issue is being actively exploited.
- **Delayed disclosure**: may be necessary for complex issues.

## Scope

This policy applies to MailiaM (all supported versions), its official Docker
images, and documentation that could lead to insecure configurations.

**Out of scope:** third-party integrations or plugins, issues requiring physical
access, social engineering attacks, and attacks requiring compromised
credentials (unless the vulnerability enables credential compromise).

## Security Measures

- Dependency auditing with `cargo audit`.
- Automated security scanning in CI.
- Rust security best practices.
- Prompt updates for critical dependencies.
- Secure remote handling of upstream advisories.

## Acknowledgments

Security researchers who report vulnerabilities will be credited in our GitHub
Security Advisories (unless they prefer to remain anonymous).

*Effective as of December 2026 and may be updated periodically.*