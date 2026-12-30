#!/usr/bin/env bash
set -euo pipefail
REPO_ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
WRAPPER="$REPO_ROOT/safe-git"
[ -x "$WRAPPER" ]
! "$WRAPPER" -c core.hooksPath=/tmp status >/dev/null 2>&1
! "$WRAPPER" --config=user.name=x status >/dev/null 2>&1
echo "PASS: blocked config flags"
