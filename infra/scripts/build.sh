#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
cd "$ROOT"
db="${1:-$ROOT}"
out="${2:-$ROOT/dist}"
rm -rf "$out" && mkdir -p "$out"
cp index.html styles.css app.js "$out/"
latest="$(find "$db/data/devops" -type f -name '*.json' | sort | tail -1 || true)"
if [[ -n "$latest" ]]; then cp "$latest" "$out/data.json"; else echo '{"updated_at":"none","metrics":[],"repositories":[]}' > "$out/data.json"; fi
progress="$(find "$db/data/progress" -type f -name '*.json' | sort | tail -1 || true)"
if [[ -n "$progress" ]]; then cp "$progress" "$out/progress.json"; else echo '{"metrics":[],"repositories":[]}' > "$out/progress.json"; fi
