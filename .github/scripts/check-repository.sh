#!/usr/bin/env bash
# Inspect the Git index, including files added with --force.
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"

for file in .local-docs/probe.txt .local-docs/brand/logo.svg .local-docs/research/results.csv PRD.md ROADMAP.md brand/concepts/logo.svg; do
  if ! git check-ignore --no-index -q -- "$file"; then
    echo "Missing ignore protection for $file" >&2
    exit 1
  fi
done

if [[ -n "$(git ls-files -- .local-docs/ brand/concepts/)" ]]; then
  echo "Private drafts or branding concepts are tracked. Remove them from the index." >&2
  exit 1
fi

# Restrict this check to the project's ignore file, independent of user settings.
ignored=$(git ls-files --cached --ignored --exclude-from=.gitignore)
if [[ -n "$ignored" ]]; then
  echo "The index contains files excluded by the project .gitignore." >&2
  printf '%s\n' "$ignored" >&2
  exit 1
fi

if git grep --cached -nF '.local-docs/' -- README.md CONTRIBUTING.md CODE_OF_CONDUCT.md SECURITY.md; then
  echo "Public documents must work without private drafts." >&2
  exit 1
else
  status=$?
  if [[ "$status" != 1 ]]; then exit "$status"; fi
fi
echo 'Repository checks passed.'
