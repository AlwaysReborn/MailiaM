<p align="center">
  <a href="https://github.com/AlwaysReborn/MailiaM">
    <img src="https://img.shields.io/badge/MailiaM-100%25_FOSS-2ea44f" height="40" alt="MailiaM — 100% FOSS">
  </a>
</p>

<h3 align="center">
  100% FOSS mail &amp; collaboration server with native Delta Chat support<br>
  (JMAP, IMAP, POP3, SMTP, CalDAV, CardDAV, WebDAV + Delta Chat)
</h3>

<br>

<p align="center">
  <a href="https://github.com/AlwaysReborn/MailiaM/actions/workflows/ci.yml"><img src="https://img.shields.io/github/actions/workflow/status/AlwaysReborn/MailiaM/ci.yml" alt="Continuous Integration"></a>
  &nbsp;
  <a href="https://www.gnu.org/licenses/agpl-3.0.en.html"><img src="https://img.shields.io/badge/license-AGPL--3.0--only-blue" alt="License: AGPL-3.0-only"></a>
  &nbsp;
  <a href="https://github.com/AlwaysReborn/MailiaM/releases"><img src="https://img.shields.io/github/downloads/AlwaysReborn/MailiaM/total" alt="Downloads"></a>
  &nbsp;
  <a href="https://github.com/AlwaysReborn/MailiaM/blob/main/CONTRIBUTING.md"><img src="https://img.shields.io/badge/contributions-welcome-2ea44f" alt="Contributions welcome"></a>
</p>

## What is MailiaM?

**MailiaM** is a 100% FOSS mail & collaboration server forked from
[Stalwart](https://github.com/stalwartlabs/stalwart) and distributed under the
**AGPL-3.0-only** license. Written in Rust, it ships as a single, self-contained
binary supporting JMAP, IMAP4, POP3, SMTP, CalDAV, CardDAV, and WebDAV, plus a
compile-time-embedded [Delta Chat](https://delta.chat) onboarding and relay
layer.

Every feature in MailiaM is free software — there is no enterprise edition, no
proprietary add-on, and no feature gated behind a paid license.

What MailiaM changes from upstream Stalwart:

- **Removes proprietary SEL / enterprise components**, leaving a clean
  AGPL-3.0-only source tree.
- **Embeds native Delta Chat support at build time** (onboarding API, ALTCHA,
  webxdc catalog, and relay SPA) with no runtime download or unzip.
- **Ships a one-command installer** and container images under the MailiaM name.

---

## Quick Start

Supported platforms: Linux (`x86_64`, `aarch64`, `armv7`), FreeBSD (`amd64`), Windows (`mailiam.exe` via Releases). No macOS (Darwin) build and no package manager.

What this gives you:

- Mail and collaboration protocols: JMAP, IMAP4, POP3, SMTP, CalDAV, CardDAV, WebDAV.
- Web admin at `/admin` and self-service at `/account`.
- Optional Delta Chat onboarding API, Altcha, WebXDC catalog, and relay SPA.

### Install with the script (recommended)

```bash
curl -fsSL https://raw.githubusercontent.com/AlwaysReborn/MailiaM/main/install.sh | sh
```

No curl? Swap `curl -fsSL` for `wget -qO-` on Linux, or `fetch -qo -` on FreeBSD.

To review first, save the script locally and run it directly. To pin a release binary, pass `sh -s -- --version vX.Y.Z` (see sh install.sh --help for flags).

### Run the container

```bash
docker run -d --name mailiam \
  -e MAILIAM_RECOVERY_ADMIN=admin:CHANGE_ME \
  -v mailiam-config:/etc/mailiam \
  -v mailiam-data:/var/lib/mailiam \
  -p 80:80 -p 443:443 -p 25:25 -p 110:110 -p 587:587 -p 465:465 \
  -p 143:143 -p 993:993 -p 995:995 -p 4190:4190 \
  ghcr.io/alwaysreborn/mailiam:latest
```

Host ports 25, 80, and 443 must be free. Image tags: `latest`, `nightly`, and version tags (the leading `v` is stripped from the git tag).

### First Run & Verify

`install.sh` does not write `/etc/mailiam/config.json` (`/usr/local/etc/mailiam/config.json` on FreeBSD). On first boot MailiaM starts in bootstrap mode and opens only the recovery UI on port 80, taken from `MAILIAM_RECOVERY_MODE_PORT`, then `MAILIAM_LISTEN_HTTP`, then 80. The installer writes `MAILIAM_RECOVERY_ADMIN=admin:<password>` to `/etc/mailiam/mailiam.env` (`/usr/local/etc/mailiam/mailiam.env` on FreeBSD) and prints the password at the end. The container command above sets that variable explicitly. If it is unset, the server prints a one-time password at startup.

1. Open `http://<host>/admin` and finish setup with those credentials. MailiaM writes `config.json` when setup completes.
2. Restart to load the full listener set: `systemctl restart mailiam.service` (systemd), `service mailiam restart` (FreeBSD/SysV), `rc-service mailiam restart` (OpenRC), or `docker restart mailiam`.
3. Verify with `systemctl status mailiam` (systemd), `service mailiam status` (FreeBSD/SysV), `rc-service mailiam status` (OpenRC), or `docker ps --filter name=mailiam`, then open `http://<host>/admin` again. For container logs, run `docker logs mailiam`.

DNS records, TLS, and firewall rules are not documented in this repo. Upstream Stalwart docs: <https://stalw.art/docs/install/get-started>.

## Installation

| Method            | Targets                                                             | Best for                                                |
| ----------------- | ------------------------------------------------------------------- | ------------------------------------------------------- |
| Install script    | Linux `x86_64`/`aarch64`/`armv7`, FreeBSD `amd64`                   | Recommended for servers; service, env, and paths set up |
| Container image   | `linux/amd64`, `linux/arm64`                                        | Docker hosts; no host toolchain                         |
| Release binaries  | Linux `x86_64`/`aarch64`/`armv7`, FreeBSD `amd64`, Windows `x86_64` | Manual installs and air-gapped hosts                    |
| Build from source | Rust toolchain, container-only flow                                 | Development and custom builds                           |

<details>
<summary>Install script flags and maintenance</summary>

`install.sh [OPTIONS] [PREFIX]`

- `-y`, `--yes`, `--non-interactive`: non-interactive install using defaults
- `-u`, `--update`: update binary only
- `-d`, `--uninstall`: stop service, remove binary and service unit
- `--purge`: with `--uninstall`, delete configuration, database, and logs
- `--version <tag>`: release tag, default `latest`
- `--repo <repo|url>`: GitHub owner/repo or HTTPS base URL
- `--file <path>`: local `.tar.gz` archive
- `--prefix <path>`: installation prefix
- Port overrides: `--smtp-port`, `--submission-port`, `--submissions-port`, `--imap-port`, `--pop3-port`, `--sieve-port`, `--https-port`, `--http-port`
- TLS: `--tls` / `--no-tls`
- DeltaChat endpoints: `--dc-imap-host`, `--dc-imap-port`, `--dc-imap-security`, `--dc-smtp-host`, `--dc-smtp-port`, `--dc-smtp-security`, `--dc-ic`
- Other: `--user`, `--hostname`, `--public-url`, `--admin`, `--no-start`, `-h`/`--help`

Upgrade: `curl -fsSL https://raw.githubusercontent.com/AlwaysReborn/MailiaM/main/install.sh | bash -s -- -u`

Uninstall and purge: `curl -fsSL https://raw.githubusercontent.com/AlwaysReborn/MailiaM/main/install.sh | bash -s -- -d --purge`

Run `install.sh --help` for the full list and defaults.

</details>

Release binaries: `mailiam-x86_64-linux.tar.gz`, `mailiam-aarch64-linux.tar.gz`, `mailiam-armv7-linux.tar.gz`, `mailiam-x86_64-freebsd.tar.gz`, and `mailiam-x86_64-windows.zip` (contains `mailiam.exe`). Download from <https://github.com/AlwaysReborn/MailiaM/releases>.

## Mirror

MailiaM is also mirrored at
`https://git.fsfp.ir/AlwaysReborn/MailiaM`. GitHub remains the canonical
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
- **Observability** — OpenTelemetry and Prometheus metrics.
- **Web-based admin** — dashboard, account/domain/group management, SMTP queue,
  report viewer, log viewer, self-service portal.
- **DeltaChat** — native onboarding API, Altcha bot protection, WebXDC catalog
  and relay SPA, embedded at compile time.

## Development

Build from source inside the dev container. Host `cargo`, `rustc`, and bare `ast-grep` are not used in this repo.

```bash
sh scripts/fetch-assets.sh
docker compose exec -T mailiam-dev cargo build -p mailiam --release
docker compose exec -T mailiam-dev just ai-check mailiam
docker compose exec -T mailiam-dev just test mailiam
```

See [CONTRIBUTING.md](CONTRIBUTING.md) and [docs/developer-guides/how-to-add-a-module.md](docs/developer-guides/how-to-add-a-module.md).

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
