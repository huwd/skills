#!/usr/bin/env bats
# skills/repo-ci/scripts/verify-pins.sh: checks each workflow `uses:` pin
# against actions.lock or its upstream tag. A fake gh answers release
# queries, so nothing reaches GitHub.

load helper

setup() {
  setup_repo
  cp "$BATS_TEST_DIRNAME/../../../skills/repo-ci/scripts/verify-pins.sh" .github/scripts/
  mkdir -p .github/workflows
  export SHA=1111111111111111111111111111111111111111
  # The body is single-quoted on purpose: it expands when the fake runs.
  # shellcheck disable=SC2016
  fake gh '
case "$*" in
  # A tag with no release: gh writes the error body to stdout and fails.
  "api repos/"*"/releases/tags/v9.9.9"*|"api repos/norelease/"*)
    printf "{\"message\":\"Not Found\",\"status\":\"404\"}"; exit 1 ;;
  "api repos/"*"/releases/latest"*) printf "v4.0.0\t2026-01-02T00:00:00Z\n" ;;
  "api repos/"*"/releases/tags/"*) echo "2026-01-01T00:00:00Z" ;;
  # As on GitHub, refs/tags/ resolves tags only, while the bare endpoint
  # also accepts a branch or a SHA.
  "api repos/"*"/commits/refs/tags/v4.0.0 "*) echo "$SHA" ;;
  "api repos/"*"/commits/refs/tags/"*) exit 1 ;;
  "api repos/"*"/commits/"*) echo "$SHA" ;;
  *) echo "unexpected gh call: $*" >&2; exit 1 ;;
esac'
}

# workflow USES...: a workflow with one step for each `uses:` target.
workflow() {
  {
    printf 'on: push\njobs:\n  test:\n    runs-on: ubuntu-latest\n    steps:\n'
    printf '      - uses: %s\n' "$@"
  } > .github/workflows/ci.yml
}

# raw_step LINE...: a workflow whose steps are the given lines, unchanged.
raw_step() {
  {
    printf 'on: push\njobs:\n  test:\n    runs-on: ubuntu-latest\n    steps:\n'
    printf '%s\n' "$@"
  } > .github/workflows/ci.yml
}

# lock KEY...: an actions.lock whose dependencies are the given keys.
lock() {
  {
    printf "version: 'v0.0.3'\ndependencies:\n"
    printf "    '%s':\n        ref: 'x'\n" "$@"
  } > .github/workflows/actions.lock
}

@test "an action locked by its full tag is LOCKED" {
  workflow actions/checkout@v4.0.0
  lock actions/checkout@v4.0.0
  run .github/scripts/verify-pins.sh
  [ "$status" -eq 0 ]
  [[ $output == *$'LOCKED\tactions/checkout@v4.0.0'* ]]
}

@test "an action in a subdirectory is found by its repository in the lockfile" {
  # gh actions-lock keys github/codeql-action/init@v4.0.0 as
  # github/codeql-action@v4.0.0.
  workflow github/codeql-action/init@v4.0.0 github/codeql-action/analyze@v4.0.0
  lock github/codeql-action@v4.0.0
  run .github/scripts/verify-pins.sh
  [ "$status" -eq 0 ]
  [[ $output == *$'LOCKED\tgithub/codeql-action/init@v4.0.0'* ]]
  [[ $output == *$'LOCKED\tgithub/codeql-action/analyze@v4.0.0'* ]]
}

@test "an action in a subdirectory on a partial tag fails" {
  workflow github/codeql-action/init@v4
  lock github/codeql-action@v4
  run .github/scripts/verify-pins.sh
  [ "$status" -eq 1 ]
  [[ $output == *$'FLOATING\tgithub/codeql-action/init@v4'* ]]
}

@test "an action missing from the lockfile fails" {
  workflow actions/checkout@v4.0.0
  lock actions/setup-python@v4.0.0
  run .github/scripts/verify-pins.sh
  [ "$status" -eq 1 ]
  [[ $output == *$'UNPINNED\tactions/checkout@v4.0.0'* ]]
}

@test "a locked tag with no release shows - for its date" {
  workflow actions/checkout@v9.9.9
  lock actions/checkout@v9.9.9
  run .github/scripts/verify-pins.sh
  [ "$status" -eq 0 ]
  [[ $output == *$'LOCKED\tactions/checkout@v9.9.9\tv9.9.9\t-\tv4.0.0'* ]]
  [[ $output != *Not\ Found* ]]
}

@test "a repository with no releases shows - for its latest release" {
  workflow norelease/action@v1.0.0
  lock norelease/action@v1.0.0
  run .github/scripts/verify-pins.sh
  [ "$status" -eq 0 ]
  [[ $output == *$'LOCKED\tnorelease/action@v1.0.0\tv1.0.0\t-\t-\t-'* ]]
  [[ $output != *Not\ Found* ]]
}

@test "a mixed-case owner matches its lowercase lockfile key" {
  # gh actions-lock lowercases owner and repository names.
  workflow Boostport/setup-cloudflare-warp@v1.19.0
  lock boostport/setup-cloudflare-warp@v1.19.0
  run .github/scripts/verify-pins.sh
  [ "$status" -eq 0 ]
  [[ $output == *$'LOCKED\tBoostport/setup-cloudflare-warp@v1.19.0'* ]]
}

@test "a mixed-case owner on a partial tag fails as FLOATING" {
  workflow Boostport/setup-cloudflare-warp@v1
  lock boostport/setup-cloudflare-warp@v1
  run .github/scripts/verify-pins.sh
  [ "$status" -eq 1 ]
  [[ $output == *$'FLOATING\tBoostport/setup-cloudflare-warp@v1'* ]]
}

@test "a flow-mapping step fails as UNPARSED" {
  raw_step '      - {uses: actions/checkout@v7}'
  run .github/scripts/verify-pins.sh
  [ "$status" -eq 1 ]
  [[ $output == *$'UNPARSED\t- {uses: actions/checkout@v7}'* ]]
}

@test "a quoted uses key fails as UNPARSED" {
  raw_step '      - "uses": actions/checkout@v7'
  run .github/scripts/verify-pins.sh
  [ "$status" -eq 1 ]
  [[ $output == *$'UNPARSED\t- "uses": actions/checkout@v7'* ]]
}

@test "a block-scalar uses value fails as UNPARSED" {
  raw_step '      - uses: >-' '          actions/checkout@v7'
  run .github/scripts/verify-pins.sh
  [ "$status" -eq 1 ]
  [[ $output == *$'UNPARSED\t- uses: >-'* ]]
}

@test "comments, local actions and similar words are not UNPARSED" {
  raw_step '      # - {uses: actions/checkout@v7}' '      - uses: ./local' \
    '      - uses: docker://alpine:3' '      - run: echo "reuses: nothing"'
  run .github/scripts/verify-pins.sh
  [ "$status" -eq 0 ]
  [[ $output != *UNPARSED* ]]
}

@test "a last line with no newline is checked" {
  printf 'steps:\n  - uses: actions/checkout@main' > .github/workflows/ci.yml
  run .github/scripts/verify-pins.sh
  [ "$status" -eq 1 ]
  [[ $output == *$'UNPINNED\tactions/checkout@main'* ]]
}

@test "a last line with no newline does not join the next file" {
  printf 'steps:\n  - uses: actions/checkout@main' > .github/workflows/a.yml
  printf -- '- uses: actions/cache@main\n' > .github/workflows/b.yml
  run .github/scripts/verify-pins.sh
  [ "$status" -eq 1 ]
  [[ $output == *$'UNPINNED\tactions/checkout@main\tmain'* ]]
  [[ $output == *$'UNPINNED\tactions/cache@main\tmain'* ]]
}

@test "a missing file fails and is named" {
  workflow actions/checkout@v4.0.0
  lock actions/checkout@v4.0.0
  run .github/scripts/verify-pins.sh .github/workflows/ci.yml missing.yml
  [ "$status" -eq 1 ]
  [[ $output == *"cannot read missing.yml"* ]]
}

@test "a file name containing = is read" {
  # awk treats an operand such as a=b.yml as a variable assignment.
  printf -- '- uses: actions/checkout@main\n' > a=b.yml
  run .github/scripts/verify-pins.sh a=b.yml
  [ "$status" -eq 1 ]
  [[ $output == *$'UNPINNED\tactions/checkout@main'* ]]
}

@test "a SHA pin whose comment is its release tag is OK" {
  workflow "acme/shared/.github/workflows/ci.yml@$SHA # v4.0.0"
  run .github/scripts/verify-pins.sh
  [ "$status" -eq 0 ]
  [[ $output == *$'OK\tacme/shared/.github/workflows/ci.yml@'* ]]
}

@test "a SHA pin whose comment is a branch fails" {
  workflow "acme/shared/.github/workflows/ci.yml@$SHA # main"
  run .github/scripts/verify-pins.sh
  [ "$status" -eq 1 ]
  [[ $output == *$'UNRESOLVED\tacme/shared/.github/workflows/ci.yml@'* ]]
}

@test "a SHA pin whose comment is its own SHA fails" {
  workflow "acme/shared/.github/workflows/ci.yml@$SHA # $SHA"
  run .github/scripts/verify-pins.sh
  [ "$status" -eq 1 ]
  [[ $output == *$'UNRESOLVED\t'* ]]
}
