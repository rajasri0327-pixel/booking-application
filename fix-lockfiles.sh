#!/usr/bin/env bash
# Run from the project root: bash fix-lockfiles.sh
set -e

for dir in . server client; do
  echo "==> Fixing $dir"
  (
    cd "$dir"
    rm -rf node_modules package-lock.json
    npm install
  )
done

git add package-lock.json server/package-lock.json client/package-lock.json
git commit -m "Regenerate package-lock files" || true
git push
echo "Done. Lock files synced and pushed."
