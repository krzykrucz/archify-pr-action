#!/usr/bin/env bash
set -euo pipefail
# Pinned archify version: tag v3.3.5. Update SHA + tag together, then verify the fixture semantic contract and determinism.
ARCHIFY_SHA="9045d28304f325409b5170198633bb653fc203b9"
DEST="${1:-.archify-vendor}"
rm -rf "$DEST"
mkdir -p "$DEST"
curl -fsSL "https://codeload.github.com/tt-a1i/archify/tar.gz/${ARCHIFY_SHA}" \
  | tar -xz -C "$DEST" --strip-components=2 "archify-${ARCHIFY_SHA}/archify"
echo "archify vendored at ${DEST} (pinned ${ARCHIFY_SHA})"
