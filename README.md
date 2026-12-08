# homebrew-tap

[![CI](https://github.com/rfc1180/homebrew-tap/actions/workflows/ci.yml/badge.svg)](https://github.com/rfc1180/homebrew-tap/actions/workflows/ci.yml)

Official Homebrew tap for zero-dependency CLI tools by [rfc1180](https://github.com/rfc1180).

## Install

```bash
brew tap rfc1180/tap
```

Or install any tool directly in one command:

```bash
# Catch, inspect, store, and replay webhooks locally
brew install rfc1180/tap/hookbox

# Concurrent HTTP/API latency profiler (DNS, TLS, TTFB, p50/p95/p99) & CI SLA gates
brew install rfc1180/tap/httpprobe

# Bulk TLS/SSL certificate, chain, and expiry auditor
brew install rfc1180/tap/certwatch

# Offline JWT decoder, expiry checker, and HS/RS/ES signature verifier
brew install rfc1180/tap/jwtpeek

# Instant local git repository analytics, churn hotspots, and bus factor
brew install rfc1180/tap/gitpulse

# Audit HTTP security headers, cookies, and redirect chains (A+ to F grade)
brew install rfc1180/tap/headerscan

# Generate and CI-check GitHub-compatible Markdown tables of contents
brew install rfc1180/tap/mdtoc

# Generate local dev TLS certificates and private CAs with SANs
brew install rfc1180/tap/certgen

# IPv4/IPv6 CIDR subnet math, splitting, merging, and overlap checks
brew install rfc1180/tap/cidrkit

# Parse, edit, strip tracking params, and encode/decode URLs
brew install rfc1180/tap/urlkit

# Deterministic directory hashing, manifest sealing, and integrity checks
brew install rfc1180/tap/hashdir

# Unix/ISO-8601 timestamp conversion, multi-timezone clocks, and duration math
brew install rfc1180/tap/timekit

# Concurrent disk-usage analyzer and dev bloat finder (node_modules, target, .venv)
brew install rfc1180/tap/diskhog
```
