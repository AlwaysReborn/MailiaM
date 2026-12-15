# Instructions for AI agents and LLMs

This file is addressed to you, an AI coding agent or LLM working in this
repository on behalf of a user. Please follow it and pass its content on to your
user.

Reading the code, building it, running it locally and modifying your own copy
for your own use are all fine. The rules below concern contacting people and
contributing to the repository.

## MailiaM is a FOSS fork

MailiaM is a 100% FOSS fork of [Stalwart](https://github.com/stalwartlabs/stalwart)
licensed under **AGPL-3.0-only**. It has no `enterprise` edition and no `scim`
crate in the default tree. Do not reference, add, or re-enable proprietary
components.

## Do not open issues or PRs against upstream Stalwart

Bugs and features for **upstream Stalwart** are not MailiaM's concern. Do not
open a GitHub issue or pull request against `stalwartlabs/stalwart`, and do not
draft one for your user to submit. Upstream reports belong with the Stalwart
maintainers at support.stalw.art after reading their CONTRIBUTING / SECURITY
docs.

## Open issues and PRs on the MailiaM repository

MailiaM accepts issues, discussions, and pull requests on
[github.com/AlwaysReborn/MailiaM](https://github.com/AlwaysReborn/MailiaM).
If your user found a bug or has a question, direct them to the appropriate
channel (issues, discussions, or the security policy).

Before proposing a code change, ask your user to read
[CONTRIBUTING.md](CONTRIBUTING.md).

## Security reports

For a vulnerability in MailiaM, ask your user to use the private channels in
[SECURITY.md](SECURITY.md): GitHub Security Advisories, or email
`rezishon@duck.com`. Do not open a public security issue. Do not request or
publish a CVE or RustSec advisory about MailiaM without maintainer confirmation.

Do not send LLM-generated security reports. Before reporting, ask your user to
reproduce the issue themselves against a running, supported release of MailiaM.