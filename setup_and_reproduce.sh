#!/usr/bin/env bash
# Recreate the whole ToaD experiment (IDATG2208 portfolio, paper 2) from a fresh clone.
#
#   1. setup.sh      builds the authors' LightGBM fork and installs it into .venv
#   2. reproduce.sh  downloads the data and runs both notebooks
#
# Usage:   bash setup_and_reproduce.sh
# Needs:   git, uv, cmake, a C++ compiler (see setup.sh)

# Re-run under bash if started as `sh setup_and_reproduce.sh`.
[ -n "${BASH_VERSION:-}" ] || exec bash "$0" "$@"

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

bash "$REPO_ROOT/setup.sh"
bash "$REPO_ROOT/reproduce.sh"
