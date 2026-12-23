#!/usr/bin/env bash
# Installs the Nushell that vouch runs on. vouch would download the latest
# release without verifying it, unless it finds `nu` on the PATH.
set -euo pipefail

version=0.113.1
sha256=7faea21f8a49edf760c7bb9267f7702827937b19fc7dce412716b1cacbf38ae7
name="nu-$version-x86_64-unknown-linux-musl"

cd "$RUNNER_TEMP"
curl -sSfL --retry 3 -o nu.tar.gz "https://github.com/nushell/nushell/releases/download/$version/$name.tar.gz"
echo "$sha256  nu.tar.gz" | sha256sum --check
tar -xzf nu.tar.gz "$name/nu"
echo "$RUNNER_TEMP/$name" >> "$GITHUB_PATH"
