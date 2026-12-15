<p align="center">
    <a href="https://github.com/AlwaysReborn/MailiaM">
    <img src="https://img.shields.io/badge/MailiaM-100%25_FOSS-2ea44f?style=flat-square&logo=letterboxd" height="40">
    </a>
</p>

<h3 align="center">
  100% FOSS mail & collaboration server with native DeltaChat support 🛡️ <br/>(IMAP, JMAP, SMTP, CalDAV, CardDAV, WebDAV + DeltaChat)
</h3>

<br>

<p align="center">
  <a href="https://github.com/AlwaysReborn/MailiaM/actions/workflows/ci.yml"><img src="https://img.shields.io/github/actions/workflow/status/AlwaysReborn/MailiaM/ci.yml?style=flat-square" alt="continuous integration"></a>
  &nbsp;
  <a href="https://www.gnu.org/licenses/agpl-3.0.en.html"><img src="https://img.shields.io/badge/License-AGPL--3.0--only-blue.svg?label=license&style=flat-square" alt="License: AGPL-3.0-only"></a>
  &nbsp;
  <a href="https://github.com/AlwaysReborn/MailiaM/releases"><img src="https://img.shields.io/github/downloads/AlwaysReborn/MailiaM/total?style=flat-square" alt="downloads"></a>
  &nbsp;
  <a href="https://github.com/AlwaysReborn/MailiaM/blob/main/CONTRIBUTING.md"><img src="https://img.shields.io/badge/contributions-welcome-2ea44f?style=flat-square" alt="contributions welcome"></a>
</p>

## What is MailiaM?

**MailiaM** is a 100% FOSS mail & collaboration server forked from
[Stalwart](https://github.com/stalwartlabs/stalwart), distributed under the
**AGPL-3.0-only** license. It is written in Rust and ships as a single,
zero-overhead binary with JMAP, IMAP4, POP3, SMTP, CalDAV, CardDAV and WebDAV
support, plus a compile-time-embedded [DeltaChat](https://delta.chat) onboarding
and relay layer.

It exists because an always-free, fully open mail server matters. Every feature
in MailiaM is free software — there is no enterprise edition, no proprietary
add-on, and no feature gated behind a license.

Why the fork? MailiaM takes the upstream Stalwart codebase and:

- **Removes the proprietary SELv2 / enterprise components**, leaving a clean
  AGPL-3.0-only tree.
- **Adds native DeltaChat support** at build time (onboarding API, Altcha,
  WebXDC catalog, relay SPA) with no runtime download or unzip.
- **Ships a one-command installer** and Docker images under the MailiaM name.

We are deeply grateful to **Stalwart Labs LLC** for creating and maintaining
Stalwart. MailiaM is a downstream fork of their excellent work; all upstream
copyright attribution is preserved in the source.

## Quick Start

Install the latest release on Linux, macOS, or FreeBSD:

```bash
curl -fsSL https://raw.githubusercontent.com/AlwaysReborn/MailiaM/main/install.sh | bash
```

Or run with Docker:

```bash
docker run -d --name mailiam -p 8080:8080 ghcr.io/alwaysreborn/mailiam
```

For other platforms and detailed configuration, see the
[documentation](https://stalw.art/docs/install/get-started) (upstream Stalwart
docs apply to the core server).

## Mirror

MailiaM is also mirrored at
`https://git.fsfp.ir/RISELab-Group/MailiaM`. GitHub remains the canonical
repository for issues, pull requests and releases.

## Key Features

The core server inherits Stalwart's feature set:

- **Email** — JMAP, IMAP4rev1/rev2 + extensions, POP3, SMTP with DMARC, DKIM,
  SPF, ARC, DANE, MTA-STS and SMTP TLS reporting; automated DKIM key rotation;
  inbound filtering with Sieve, MTA hooks and milter integration; distributed
  virtual queues.
- **Collaboration** — CalDAV + CalDAV Scheduling, CardDAV, WebDAV, JMAP for
  Calendars / Contacts / File Storage, sharing with fine-grained ACLs.
- **Spam & Phishing** — rule-based filtering, statistical classifier, DNSBLs,
  Pyzor, greylisting, sender reputation, spam traps.
- **Flexible storage** — RocksDB, FoundationDB, PostgreSQL, MySQL, SQLite,
  S3-compatible, Azure and Redis.
- **Secure & robust** — S/MIME & OpenPGP encryption-at-rest, automatic TLS via
  ACME, IP attack blocking, rate limiting.
- **Scalable** — peer-to-peer cluster coordination or Kafka / NATS / Redis;
  Kubernetes, Docker Swarm and Mesos support.
- **Auth** — OIDC, OAuth 2.0, LDAP / OIDC / SQL / built-in backends, 2FA-TOTP,
  app passwords, roles and permissions.
- **Observability** — OpenTelemetry, Prometheus, webhooks, alerts, live tracing.
- **Web-based admin** — dashboard, account/domain/group management, SMTP queue,
  report viewer, log viewer, self-service portal.
- **DeltaChat** — native onboarding API, Altcha bot protection, WebXDC catalog
  and relay SPA, embedded at compile time.

## Get Started

Install MailiaM on your server by following the instructions for your platform
(upstream Stalwart platform docs apply):

- [Linux / macOS / FreeBSD](https://stalw.art/docs/install/platform/linux)
- [Windows](https://stalw.art/docs/install/platform/windows)
- [Docker](https://stalw.art/docs/install/platform/docker)

## Support

- Report bugs and request features via
  [GitHub Issues](https://github.com/AlwaysReborn/MailiaM/issues).
- Ask questions in
  [GitHub Discussions](https://github.com/AlwaysReborn/MailiaM/discussions).
- Report security vulnerabilities privately via
  [SECURITY.md](SECURITY.md).

## Contributing

Contributions are welcome. Please read [CONTRIBUTING.md](CONTRIBUTING.md) before
opening a pull request. All contributions are licensed under AGPL-3.0-only.

## Attribution

This project is a fork of [Stalwart](https://www.stalw.art), created and
maintained by **Stalwart Labs LLC**. Upstream copyright and license notices are
preserved throughout the source tree. Thank you to the entire Stalwart
community for the foundation this project builds on.

## License

This project is licensed under the **GNU Affero General Public License v3.0**
([AGPL-3.0-only](./LICENSES/AGPL-3.0-only.txt)). It is free software: you are
free to use, modify, and redistribute it, provided modified versions are also
distributed under the same license.

## Copyright

Copyright (C) 2020, Stalwart Labs LLC — upstream [Stalwart](https://stalw.art).
Fork and MailiaM branding: AlwaysReborn.
Contact: Rezishon <rezishon@duck.com>.