#!/usr/bin/env bash
set -euo pipefail

BASE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

exec podman run --rm --userns=keep-id \
  -w /los22 \
  -v "$BASE/los22:/los22:Z" \
  -v "$BASE/device/lenovo/p70:/los22/device/lenovo/p70:Z" \
  -v "$BASE/vendor/lenovo/p70:/los22/vendor/lenovo/p70:Z" \
  -v "$BASE/hardware/lenovo/p70:/los22/hardware/lenovo/p70:Z" \
  -v "$BASE/kernel:/los22/kernel/lenovo/p70:Z" \
  -v "$BASE/ccache:/ccache:Z" \
  los22-builder bash -lc "$*"
