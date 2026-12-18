# The Linux build of `sdc` that the language arm runs inside profile trial-v1. It is built
# apart from the profile so that every arm runs in the same image; only the language arm's
# containers mount the binary. Debian bookworm on both sides, so the glibc matches.
#
# docker build -f trial/profile/sdc.Dockerfile --output trial/profile/bin cli
FROM rust:1.100-bookworm@sha256:e8e9a26557403bec5a37ba8b0c3f57ec0992f984ade7dee820071ab418a86b85 AS build
WORKDIR /src
COPY . .
RUN cargo build --release --locked --bin sdc

FROM scratch
COPY --from=build /src/target/release/sdc /sdc
