# xcaddy-custom

Minimal Alpine-based Caddy Docker image built with [`xcaddy`](https://github.com/caddyserver/xcaddy) and published to GitHub Container Registry:

```text
ghcr.io/ai-agent-oz/xcaddy-custom:latest
ghcr.io/ai-agent-oz/xcaddy-custom:<commit-sha>
```

## Bundled Caddy Modules

Exact module and base-image pins live in [`Dockerfile`](Dockerfile):

- [`github.com/caddy-dns/cloudflare`](https://github.com/caddy-dns/cloudflare) — Cloudflare DNS-01 ACME TLS challenge provider
- [`github.com/mholt/caddy-ratelimit`](https://github.com/mholt/caddy-ratelimit) — Distributed/sliding-window HTTP rate limiting
- [`github.com/hslatman/caddy-crowdsec-bouncer/http`](https://github.com/hslatman/caddy-crowdsec-bouncer) — CrowdSec LAPI HTTP remediation bouncer

## Supply-Chain & Vulnerability Gate

[`build.yml`](.github/workflows/build.yml) builds from scratch (`no-cache: true`, `apk upgrade --no-cache`) on `Dockerfile` changes and twice weekly (`Mon`/`Thu`), scans the image archive with Trivy (uploading SARIF to GitHub Security and blocking GHCR push on any fixable `CRITICAL` or `HIGH` CVE), and publishes vetted images with BuildKit SBOM and max-mode provenance attestations.
