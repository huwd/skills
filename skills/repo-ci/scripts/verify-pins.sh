#!/usr/bin/env bash
# Check workflow pins against their upstream release tags.
#
# For every `uses: OWNER/REPO[/PATH]@REF` in the given workflow files
# (default: .github/workflows/*.yml and *.yaml):
#
# - a 40-character SHA must carry a `# TAG` comment, and the tag must
#   resolve, as a tag, to that commit through the GitHub API;
# - any other ref must be a full version tag (vX.Y.Z) covered by
#   .github/workflows/actions.lock; reusable workflow calls, which the
#   lockfile does not lock, must use a SHA;
# - local (./) and docker:// references are skipped;
# - a `uses` key written in a form this script cannot read fails.
#
# Prints one tab-separated line per pin: status, target, pinned tag and its
# release date, latest release and its date. A release newer than the pin
# is information, not a failure: a Dependabot cooldown waits for it on
# purpose. Exits 1 if any pin is wrong or unverified.
#
# Needs gh, authenticated or with GH_TOKEN set. Read-only.
set -euo pipefail

if (( $# == 0 )); then
  shopt -s nullglob
  set -- .github/workflows/*.yml .github/workflows/*.yaml
fi
if (( $# == 0 )); then
  echo "verify-pins: no workflow files found" >&2
  exit 1
fi

# Check every file up front: the files are read in a process substitution,
# whose exit status set -e never sees, so a missing one would go unchecked.
for file in "$@"; do
  if [[ ! -f $file || ! -r $file ]]; then
    echo "verify-pins: cannot read $file" >&2
    exit 1
  fi
done

lockfile=.github/workflows/actions.lock
status=0
seen=$'\n'

# A failed gh api call still writes the error body to stdout, so keep its
# output only when it succeeds.
release_date() { # repo tag -> publication date, or "-" when the tag has no release
  local date
  if date=$(gh api "repos/$1/releases/tags/$2" --jq .published_at 2>/dev/null); then
    echo "$date"
  else
    echo "-"
  fi
}

latest_release() { # repo -> "tag<TAB>date", or "-<TAB>-"
  local latest
  if latest=$(gh api "repos/$1/releases/latest" --jq '.tag_name + "\t" + .published_at' 2>/dev/null); then
    echo "$latest"
  else
    printf -- '-\t-\n'
  fi
}

# `uses: TARGET # TAG`, optionally quoted: group 1 is TARGET, group 3 is TAG.
q="['\"]?"
uses_re="^[[:space:]]*-?[[:space:]]*uses:[[:space:]]*${q}"
uses_re+="([^[:space:]'\"#]+)${q}"
uses_re+="[[:space:]]*(#[[:space:]]*([^[:space:]]+))?"

# Any other line that sets a `uses` key, such as a flow mapping
# (`- {uses: owner/repo@v1}`) or a quoted key. It fails rather than being
# skipped, so a step's formatting cannot hide a pin. This errs towards
# failing: a run: line containing `"uses:` also matches.
any_uses_re="(^|[[:space:]{,])['\"]?uses['\"]?[[:space:]]*:"

unparsed() { # line -> UNPARSED row, with leading space trimmed
  printf 'UNPARSED\t%s\t-\t-\t-\t-\n' "${1#"${1%%[![:space:]]*}"}"
}

# Print the files with a newline after each last line. Without one, `read`
# drops the line, and cat would join it to the next file's first line.
# Redirecting stops awk reading a name such as a=b.yml as an assignment.
workflow_lines() {
  local file
  for file in "$@"; do awk 1 < "$file"; done
}

printf 'STATUS\tTARGET\tPINNED\tPINNED_DATE\tLATEST\tLATEST_DATE\n'
while IFS= read -r line; do
  if ! [[ $line =~ $uses_re ]]; then
    if [[ $line =~ $any_uses_re && ! $line =~ ^[[:space:]]*# ]]; then
      unparsed "$line"
      status=1
    fi
    continue
  fi
  target=${BASH_REMATCH[1]}
  comment=${BASH_REMATCH[3]:-}
  [[ $target == ./* || $target == docker://* || $target == '$/'* ]] && continue
  # A remote action always has @ref. Without one the value was not read, as
  # with a block scalar (`uses: >-`) whose action is on the next line.
  if [[ $target != *@* ]]; then
    unparsed "$line"
    status=1
    continue
  fi
  [[ $seen == *$'\n'"$target $comment"$'\n'* ]] && continue
  seen+="$target $comment"$'\n'
  name=${target%@*}
  ref=${target##*@}
  repo=$(cut -d/ -f1-2 <<<"$name")
  # The lockfile keys an action in a subdirectory, such as
  # github/codeql-action/init, by its repository: github/codeql-action@ref.
  # It also lowercases the owner and repository, so lookups ignore case.
  lock_key="$repo@$ref"
  latest=$(latest_release "$repo")

  if [[ $ref =~ ^[0-9a-f]{40}$ ]]; then
    if [[ -z $comment ]]; then
      printf 'NO-TAG\t%s\t-\t-\t%s\n' "$target" "$latest"
      status=1
      continue
    fi
    # refs/tags/ matches tags only. The bare endpoint also accepts a branch or
    # a SHA, so `# main` would pass with no release behind the pin.
    if ! resolved=$(gh api "repos/$repo/commits/refs/tags/$comment" --jq .sha 2>/dev/null); then
      printf 'UNRESOLVED\t%s\t%s\t-\t%s\n' "$target" "$comment" "$latest"
      status=1
      continue
    fi
    if [[ $resolved != "$ref" ]]; then
      printf 'MISMATCH\t%s\t%s (is %s)\t%s\t%s\n' "$target" "$comment" "$resolved" \
        "$(release_date "$repo" "$comment")" "$latest"
      status=1
      continue
    fi
    printf 'OK\t%s\t%s\t%s\t%s\n' "$target" "$comment" "$(release_date "$repo" "$comment")" "$latest"
  elif [[ $name == */.github/workflows/* ]]; then
    printf 'UNPINNED\t%s\t%s\t-\t%s\n' "$target" "$ref" "$latest"
    status=1
  elif [[ -f $lockfile ]] && grep -qiF "'$lock_key':" "$lockfile" \
    && ! [[ $ref =~ ^v?[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
    # Locked, but to a branch or partial tag that can move. zizmor's ref-pin
    # policy accepts these, so this job is what catches them.
    printf 'FLOATING\t%s\t%s\t-\t%s\n' "$target" "$ref" "$latest"
    status=1
  elif [[ -f $lockfile ]] && grep -qiF "'$lock_key':" "$lockfile"; then
    printf 'LOCKED\t%s\t%s\t%s\t%s\n' "$target" "$ref" "$(release_date "$repo" "$ref")" "$latest"
  else
    printf 'UNPINNED\t%s\t%s\t-\t%s\n' "$target" "$ref" "$latest"
    status=1
  fi
done < <(workflow_lines "$@")

exit "$status"
