#!/usr/bin/env bash
# Cross-build Degauss ARM binary inside a Linux container.
set -euo pipefail
cd /src
export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install -y --no-install-recommends clang ca-certificates curl build-essential
rustup target add armv7-unknown-linux-musleabihf
export DEGAUSS_SCREENSCRAPER_DEVID="${DEGAUSS_SCREENSCRAPER_DEVID:-personal}"
export DEGAUSS_SCREENSCRAPER_DEVPASSWORD="${DEGAUSS_SCREENSCRAPER_DEVPASSWORD:-personal-local-build}"
export CC_armv7_unknown_linux_musleabihf=clang
# Font packs are large; keep codegen fan-out modest.
export CARGO_PROFILE_RELEASE_CODEGEN_UNITS=16
cargo build --release --target armv7-unknown-linux-musleabihf -j "$(nproc)"
ls -lh target/armv7-unknown-linux-musleabihf/release/degauss
