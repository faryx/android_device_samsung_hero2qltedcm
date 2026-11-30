#!/usr/bin/env bash
set -euo pipefail
PATCH_DIR="$(cd "$(dirname "$0")" && pwd)"
TOP="$(cd "$PATCH_DIR/../../../.." && pwd)"
git -C "$TOP/bionic" apply --check "$PATCH_DIR/0001-bionic-pthread_mutex_destroy-oreo-blobs.patch" 2>/dev/null \
  && git -C "$TOP/bionic" apply "$PATCH_DIR/0001-bionic-pthread_mutex_destroy-oreo-blobs.patch" \
  && echo "[APPLIED] bionic pthread_mutex patch" || echo "[SKIP] bionic patch already applied"
git -C "$TOP/vendor/arrow" apply --check "$PATCH_DIR/0002-vendor-arrow-use-system-host-gcc.patch" 2>/dev/null \
  && git -C "$TOP/vendor/arrow" apply "$PATCH_DIR/0002-vendor-arrow-use-system-host-gcc.patch" \
  && echo "[APPLIED] vendor/arrow host gcc patch" || echo "[SKIP] vendor/arrow patch already applied"
