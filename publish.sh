#!/usr/bin/env bash
# One-command publish — stage every change, commit, push to GitHub.
# Pages auto-rebuilds within ~60s.
#
# Usage:
#   ./publish.sh                    -> commit with auto-message (timestamp)
#   ./publish.sh "Your message"     -> commit with custom message

set -e

cd "$(dirname "$0")"

# Anything to publish?
if [ -z "$(git status --porcelain)" ]; then
  echo "Nothing to publish — working tree is clean."
  exit 0
fi

MSG="${1:-Update site $(date '+%Y-%m-%d %H:%M')}"

git add -A
git commit -m "$MSG"
git push

echo ""
echo "✅ Published. Live site rebuilds within ~60 seconds:"
echo "   https://matteocurl.github.io/ascendos-website/"
