#!/usr/bin/env bash
# Run from the product repo. Keep changesets, local env files and untracked work out of tests.
set -euo pipefail
main=${1:?expected main SHA}
production=${2:?expected production SHA}
verify_refs() {
  git fetch --no-tags origin refs/heads/main:refs/remotes/origin/main \
    refs/heads/production:refs/remotes/origin/production
  if [[ $(git rev-parse origin/main) != "$main" || $(git rev-parse origin/production) != "$production" ]]; then
    echo "Release refs changed. Refresh the PR and run all checks again." >&2
    exit 1
  fi
}
verify_refs
tree=$(git merge-tree --write-tree "$production" "$main")
if [[ "$tree" != "$(git rev-parse "$main^{tree}")" ]]; then
  echo "Production merge would differ from main. Reconcile the branches first." >&2
  exit 1
fi
if git cat-file -e "$main:.github/integration-cutover-hold.md" 2>/dev/null; then
  echo "Integration cutover is held. Do not promote." >&2
  exit 1
fi

source_repo=$(git rev-parse --show-toplevel)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
(
  cd "$tmp"
  git init --quiet
  git fetch --quiet --no-tags "$source_repo" \
    "$main:refs/remotes/origin/main" "$production:refs/remotes/origin/production"
  git checkout --quiet --detach "$main"
  # Never pass the caller's deployed database, Redis or provider credentials to checks.
  env -i HOME="$HOME" PATH="$PATH" CI=true pnpm install --frozen-lockfile
  env -i HOME="$HOME" PATH="$PATH" CI=true pnpm run check:release
  git diff --exit-code HEAD --
)
verify_refs
printf 'Verified main %s against production %s\n' "$main" "$production"
