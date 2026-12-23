#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

echo "Watching assets/, env/ and lib/ — assets.gen.dart updates when you add, rename or delete a file."
exec dart run build_runner watch --delete-conflicting-outputs
