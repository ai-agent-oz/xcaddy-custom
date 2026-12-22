FROM caddy:2.11.9-builder-alpine AS builder

RUN xcaddy build \
    --with github.com/caddy-dns/cloudflare@v0.2.4 \
    --with github.com/mholt/caddy-ratelimit@5625512f24f6f59d6f64fb3aafe5eecff0b286db \
    --with github.com/hslatman/caddy-crowdsec-bouncer/http@v0.15.1 \
    --replace golang.org/x/net=golang.org/x/net@v0.65.0 \
    --replace github.com/klauspost/compress=github.com/klauspost/compress@v1.20.3

FROM caddy:2.11.9-alpine

RUN apk upgrade --no-cache

COPY --from=builder /usr/bin/caddy /usr/bin/caddy
