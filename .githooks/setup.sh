#!/bin/bash
# Setup script — point git to the repo's hooks directory
# Run once after cloning: bash .githooks/setup.sh

cd "$(dirname "$0")/.." || exit 1
git config core.hooksPath .githooks
chmod +x .githooks/commit-msg .githooks/pre-merge-commit .githooks/post-merge
echo "✅ Git hooks configured. Using .githooks/ directory."
