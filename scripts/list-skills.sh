#!/usr/bin/env bash
set -euo pipefail

# Listet die Pfade aller SKILL.md-Dateien im Repo auf, alphabetisch sortiert.

REPO="$(cd "$(dirname "$0")/.." && pwd)"

cd "$REPO"
find . -name SKILL.md -not -path '*/node_modules/*' | sed 's|^\./||' | sort
