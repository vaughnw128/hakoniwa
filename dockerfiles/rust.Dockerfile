# Rust base Dockerfile
FROM rust:1.99@sha256:8a4e90c7946b74626488b1446f712c0fe0ed1a596cbd3d871684bc9c5433ae07 AS builder

WORKDIR /build

COPY Cargo.toml Cargo.lock ./
RUN mkdir src && echo "fn main() {}" > src/main.rs && \
    cargo build --release && \
    rm -rf src

COPY . .
RUN touch src/main.rs && cargo build --release

# Runtime
FROM cgr.dev/chainguard/glibc-dynamic:latest AS runtime

COPY --from=builder /build/target/release/my-app /usr/local/bin/app

ENTRYPOINT ["/usr/local/bin/app"]
