# Rust base Dockerfile
FROM rust:1.100@sha256:d8efef4176c256ac3b3a94cb964ce570e37906df5a818b4e8a0993a886b5932f AS builder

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
