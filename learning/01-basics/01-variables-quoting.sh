#!/usr/bin/env bash
set -euo pipefail

readonly SCRIPT_NAME="$(basename "$0")"
USER_NAME="${1:-Linux User}"

echo "Running: $SCRIPT_NAME"
echo "Hello, $USER_NAME! Today is $(date '+%Y-%m-%d')."
