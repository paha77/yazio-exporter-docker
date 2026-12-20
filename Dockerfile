FROM rust:bookworm AS builder

ADD https://github.com/1zun4/yazio-exporter/archive/refs/heads/main.tar.gz /tmp/source.tar.gz
WORKDIR /src
RUN tar -xzf /tmp/source.tar.gz --strip-components=1 \
    && cargo build --release --locked \
    && install -m 755 target/release/yazio-exporter /usr/local/bin/yazio-exporter

FROM debian:bookworm-slim
RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates \
    && rm -rf /var/lib/apt/lists/*
COPY --from=builder /usr/local/bin/yazio-exporter /usr/local/bin/yazio-exporter
WORKDIR /export
ENTRYPOINT ["yazio-exporter"]
