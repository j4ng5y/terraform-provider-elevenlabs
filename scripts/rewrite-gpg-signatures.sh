#!/usr/bin/env bash
# Re-sign all commits and tags with the current GPG key.
# Run from repo root. After running you must force-push and re-push tags.
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_ROOT"

# 1) Save tag metadata (name, commit subject, tag message) so we can re-create after rebase
TAG_BACKUP="$REPO_ROOT/.tag-backup-$$"
trap 'rm -f "$TAG_BACKUP"' EXIT

# Use tab as delimiter (subjects/messages rarely contain tabs)
echo "Saving tag metadata..."
for t in $(git tag -l); do
  commit_subject="$(git log -1 --format=%s "${t}^{commit}")"
  tag_message="$(git tag -l -n1 "$t" | sed 's/^[^	]*	//')"
  printf '%s\t%s\t%s\n' "$t" "$commit_subject" "$tag_message" >> "$TAG_BACKUP"
done
echo "Saved $(wc -l < "$TAG_BACKUP") tags."

# 2) Re-sign all commits (rewrites history; new SHAs)
echo "Re-signing all commits (GPG passphrase may be prompted multiple times)..."
git rebase --exec 'git commit --amend --no-edit -S' --root

# 3) Delete old tags (they point to pre-rebase commits)
echo "Removing old tags..."
while IFS= read -r line; do
  t="${line%%$'\t'*}"
  git tag -d "$t" 2>/dev/null || true
done < "$TAG_BACKUP"

# 4) Re-create signed tags at the new commits (match by commit subject)
echo "Re-creating signed tags..."
while IFS= read -r line; do
  t="${line%%$'\t'*}"
  rest="${line#*$'\t'}"
  commit_subject="${rest%%$'\t'*}"
  tag_message="${rest#*$'\t'}"
  new_commit=""
  while IFS= read -r sha; do
    if [[ "$(git log -1 --format=%s "$sha")" == "$commit_subject" ]]; then
      new_commit="$sha"
      break
    fi
  done < <(git rev-list --reverse HEAD)
  if [[ -z "$new_commit" ]]; then
    echo "Warning: could not find commit with subject: $commit_subject (tag $t)" >&2
    continue
  fi
  git tag -s "$t" "$new_commit" -m "$tag_message"
  echo "  $t -> $new_commit"
done < "$TAG_BACKUP"

echo "Done. Next steps:"
echo "  1. Push with lease: git push --force-with-lease"
echo "  2. Push tags:        git push origin --tags"
echo "  3. If tags already exist on remote, delete them first: git push origin --delete v0.1.0 v0.2.0 ... then push --tags"
