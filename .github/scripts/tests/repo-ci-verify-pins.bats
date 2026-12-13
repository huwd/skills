#!/usr/bin/env bats
# skills/repo-ci/scripts/verify-pins.sh: checks each workflow `uses:` pin
# against actions.lock or its upstream tag. A fake gh answers release
# queries, so nothing reaches GitHub.

load helper

setup() {
  setup_repo
  cp "$BATS_TEST_DIRNAME/../../../skills/repo-ci/scripts/verify-pins.sh" .github/scripts/
  mkdir -p .github/workflows
  # The body is single-quoted on purpose: it expands when the fake runs.
  # shellcheck disable=SC2016
  fake gh '
case "$*" in
  # A tag with no release: gh writes the error body to stdout and fails.
  "api repos/"*"/releases/tags/v9.9.9"*|"api repos/norelease/"*)
    printf "{\"message\":\"Not Found\",\"status\":\"404\"}"; exit 1 ;;
  "api repos/"*"/releases/latest"*) printf "v4.0.0\t2026-01-02T00:00:00Z\n" ;;
  "api repos/"*"/releases/tags/"*) echo "2026-01-01T00:00:00Z" ;;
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
