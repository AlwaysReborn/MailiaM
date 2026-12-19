set shell := ["bash", "-euo", "pipefail", "-c"]

http_pkg := "http@" + `awk -F'"' '/^version *=/{print $2; exit}' crates/http/Cargo.toml`

# List available recipes
default:
    @just --list

# Fast targeted compiler check (short format, no ANSI color)
check crate:
    CARGO_TERM_COLOR=never cargo check -p {{ if crate == "http" { http_pkg } else { crate } }} --message-format=short

# Compact compiler check (errors only, capped at 20 lines)
ai-check crate:
    #!/usr/bin/env bash
    set -uo pipefail
    pkg="{{ if crate == "http" { http_pkg } else { crate } }}"
    out=$(CARGO_TERM_COLOR=never cargo check -p "$pkg" --message-format=short 2>&1)
    status=$?
    if [ "$status" -eq 0 ]; then
        echo "OK: {{crate}} compiles cleanly."
        exit 0
    fi
    filtered=$(printf '%s\n' "$out" | grep -E '(: error(\[|:)|^error)' || true)
    if [ -n "$filtered" ]; then
        total=$(printf '%s\n' "$filtered" | wc -l)
        printf '%s\n' "$filtered" | head -n 20
        echo "--- Total error lines: $total (showing up to 20) ---"
    else
        printf '%s\n' "$out" | head -n 20
    fi
    exit "$status"

# Targeted clippy lints
clippy crate:
    CARGO_TERM_COLOR=never cargo clippy -p {{ if crate == "http" { http_pkg } else { crate } }} --all-targets --message-format=short

# Check workspace formatting
fmt-check:
    cargo fmt --all --check

# Full verification pipeline for a single crate
verify crate:
    just fmt-check
    just check {{crate}}
    just clippy {{crate}}
    just test {{crate}}

# Unit tests for a single crate (uses cargo-nextest when installed)
test crate filter="":
    #!/usr/bin/env bash
    set -euo pipefail
    pkg="{{ if crate == "http" { http_pkg } else { crate } }}"
    if command -v cargo-nextest >/dev/null 2>&1; then
        if [ -n "{{filter}}" ]; then
            cargo nextest run -p "$pkg" --lib "{{filter}}"
        else
            cargo nextest run -p "$pkg" --lib
        fi
    else
        if [ -n "{{filter}}" ]; then
            cargo test -p "$pkg" --lib "{{filter}}"
        else
            cargo test -p "$pkg" --lib
        fi
    fi

# CI-aligned protocol & store unit tests
test-proto:
    STORE=RocksDb RUST_MIN_STACK=16777216 cargo test -p jmap_proto -- --nocapture
    STORE=RocksDb RUST_MIN_STACK=16777216 cargo test -p imap_proto -- --nocapture
    STORE=RocksDb RUST_MIN_STACK=16777216 cargo test -p store -- --nocapture

# Integration tests (requires Docker/testcontainers; e.g. directory, smtp, imap, jmap)
test-int filter:
    STORE=RocksDb RUST_MIN_STACK=16777216 cargo test -p tests {{filter}} -- --nocapture

# Build offline HTML docs (including private items) into host-accessible target/docs/
doc crate:
    #!/usr/bin/env bash
    set -euo pipefail
    pkg="{{ if crate == "http" { http_pkg } else { crate } }}"
    cargo doc -p "$pkg" --no-deps --document-private-items --target-dir /workspace/target/docs
    mod_name="{{crate}}"
    echo "Open on host: target/docs/doc/${mod_name//-/_}/index.html"

# Direct dependencies of a crate (1 level)
deps crate:
    cargo tree -p {{ if crate == "http" { http_pkg } else { crate } }} --depth 1 --edges normal

# Reverse workspace dependencies (blast radius before refactoring)
rev-deps crate:
    cargo tree -i {{ if crate == "http" { http_pkg } else { crate } }} --workspace --depth 1

# Internal module & visibility tree of a crate
modules crate:
    RUST_LOG=off cargo modules structure --package {{ if crate == "http" { http_pkg } else { crate } }}

# Render internal module dependency graph as SVG into host-accessible target/
modules-graph crate:
    mkdir -p /workspace/target
    RUST_LOG=off cargo modules dependencies --package {{ if crate == "http" { http_pkg } else { crate } }} --no-externs | dot -Tsvg > /workspace/target/{{crate}}-modules.svg
    @echo "Wrote target/{{crate}}-modules.svg"

# Live compiler watcher (run interactively with TTY: docker compose exec mailiam-dev just watch <crate>)
watch crate:
    bacon check -- -p {{ if crate == "http" { http_pkg } else { crate } }}

# Find unused dependencies in Cargo.toml
unused:
    cargo machete

# Fast offline license & ban gate
audit-licenses:
    cargo deny check licenses bans

# Honest RustSec advisory report (no ignores)
audit-sec:
    cargo deny check advisories

# Full license, ban & advisory audit
audit:
    cargo deny check licenses bans advisories

# Show sccache hit/miss statistics
cache-stats:
    sccache --show-stats
