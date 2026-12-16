ARG CADDY_VERSION
ARG PROXY_VERSION

FROM docker.io/library/caddy:${CADDY_VERSION}-builder AS builder

ARG CADDY_VERSION
ARG PROXY_VERSION

RUN xcaddy build v${CADDY_VERSION} \
    --with github.com/lucaslorentz/caddy-docker-proxy/v2@v${PROXY_VERSION}

FROM docker.io/library/caddy:${CADDY_VERSION}

LABEL org.opencontainers.image.source="https://github.com/mar0b/caddy-docker-proxy"
LABEL org.opencontainers.image.description="Automatically updated Caddy Docker Proxy"
LABEL org.opencontainers.image.licenses="Apache-2.0"

COPY --from=builder /usr/bin/caddy /usr/bin/caddy

CMD ["caddy", "docker-proxy"]
