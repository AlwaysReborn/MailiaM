# Contributing

Thank you for your interest in contributing to **MailiaM**. MailiaM is a 100%
FOSS fork of [Stalwart](https://github.com/stalwartlabs/stalwart) licensed under
**AGPL-3.0-only**. Contributions of all kinds — bug reports, documentation,
translations, and code — are welcome.

Please read this document in full before opening an issue or pull request.

## Ground Rules

- Be respectful and constructive. Follow the project's Code of Conduct.
- Keep pull requests small and focused on a single logical change.
- Match the style and conventions of the surrounding code.
- Make sure the project builds before opening a pull request:
  - `cargo check --workspace --all-targets`
  - `cargo fmt --all --check`
- Run targeted tests for the crate you touch (e.g. `cargo test -p tests <filter>`).
  Note: running the full workspace test suite requires native C build tools or the Docker
  toolchain (native C deps are only installed inside the build container).

## Reporting Bugs

Open a [GitHub issue](https://github.com/AlwaysReborn/MailiaM/issues) with:

- MailiaM version (`mailiam --version`).
- Steps to reproduce.
- Expected vs actual behavior.
- Any relevant logs or configuration (redacting secrets).

## Security Vulnerabilities

**Do not open a public issue for a security vulnerability.** Report it privately
via [SECURITY.md](SECURITY.md) (GitHub Security Advisories or email).

## AI-Generated Code

We accept AI-assisted coding, but every line in a pull request must be read,
understood, and reviewed by a human. You are responsible for every line you
submit, regardless of how it was produced. If you cannot explain why a change is
written the way it is, it is not ready to be submitted.

## Pull Request Process

1. Fork the repository and create a branch for your change.
2. Make your change, following the conventions above.
3. Verify with `cargo check --workspace --all-targets` and `cargo fmt --all --check`.
4. Open a pull request describing what the change does and why, and link any
   related issue.
5. Respond to review feedback. CI will run on your pull request.

## Licensing

By contributing to this project, you agree that your contributions are
distributed under the **AGPL-3.0-only** license, consistent with the rest of the
project.

## Upstream Attribution

This project is a fork of [Stalwart](https://www.stalw.art) (Copyright (C) 2020,
Stalwart Labs LLC). Upstream copyright and license notices are preserved in the
source. When submitting code that substantially reuses or modifies upstream
material, keep the original SPDX copyright headers intact.