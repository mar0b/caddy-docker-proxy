ARG CADDY_VERSION=2.11.9
ARG PROXY_VERSION=2.13.1
ARG ALPINE_VERSION=3.24

# Stage 1: Build custom Caddy
FROM docker.io/library/caddy:${CADDY_VERSION}-builder AS builder

ARG CADDY_VERSION
ARG PROXY_VERSION

RUN xcaddy build v${CADDY_VERSION} \
    --with github.com/lucaslorentz/caddy-docker-proxy/v2@v${PROXY_VERSION}

# Stage 2: Minimal Alpine runtime
FROM docker.io/library/alpine:${ALPINE_VERSION}

ARG CADDY_VERSION
ARG PROXY_VERSION

LABEL org.opencontainers.image.title="Caddy Docker Proxy"
LABEL org.opencontainers.image.source="https://github.com/mar0b/caddy-docker-proxy"
LABEL org.opencontainers.image.description="Automatically updated Caddy Docker Proxy"
LABEL org.opencontainers.image.licenses="Apache-2.0"
LABEL org.opencontainers.image.version="${CADDY_VERSION}-proxy-${PROXY_VERSION}"

RUN apk upgrade --no-cache \
    && apk add --no-cache \
        ca-certificates \
        curl \
        libcap \
        mailcap \
    && mkdir -p \
        /config/caddy \
        /data/caddy \
        /etc/caddy \
        /srv \
    && chmod 1777 /config/caddy /data/caddy

COPY --from=builder /usr/bin/caddy /usr/bin/caddy

RUN chmod +x /usr/bin/caddy \
    && setcap cap_net_bind_service=+p /usr/bin/caddy

ENV XDG_CONFIG_HOME=/config \
    XDG_DATA_HOME=/data \
    CADDY_VERSION=v${CADDY_VERSION}

WORKDIR /srv

EXPOSE 80/tcp
EXPOSE 443/tcp
EXPOSE 443/udp
EXPOSE 2019/tcp

CMD ["caddy", "docker-proxy"]
