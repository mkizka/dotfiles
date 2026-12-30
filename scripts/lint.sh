#!/usr/bin/env bash
set -euo pipefail

find install scripts home -type f \( -name install -o -name '*.sh' -o -path '*/mise/tasks/*' \) -print0 \
  | xargs -0 shellcheck
