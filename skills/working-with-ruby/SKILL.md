---
name: working-with-ruby
description: Raise and keep up the code quality of a Ruby gem or application with mutation testing (mutant), coverage gates (SimpleCov), property-based tests (Rantly), RuboCop, dependency audits (bundler-audit), quality reports (RubyCritic, debride) and YARD coverage, adding each as its own pull request and keeping its CI job passing. Use when adding or tuning any of these in a Ruby repository, when a mutant, coverage or quality job fails, or when asked to bring a Ruby project up to the same standard as another. Explaining how these tools work does not start this workflow. Not for general Ruby coding, or for CI action pinning, which repo-ci covers.
metadata:
  version: "0.1.0"
---

# Working with Ruby

Each tool here catches a different kind of weakness, and each has traps
that cost a CI run or a wrong conclusion. Add them one pull request at a
time, measure before setting any gate, and verify that a new check fails
when the code it guards is broken.

## Start by measuring

Read the repository's instructions, `Gemfile`, gemspec, `Rakefile`,
`.rubocop.yml`, `spec/spec_helper.rb` and CI workflows. Note the minimum
Ruby version: it limits which tool versions resolve. Then run what exists:
the specs, RuboCop and, once installed, a full `bundle exec mutant run`.

Report the starting point (coverage, offence counts, surviving mutations)
before changing anything. Gates are set from these numbers, not from
targets: a gate above today's figure fails every pull request until
someone fixes old code.

## Adopt in this order

Each step is a pull request of its own, merged before the next. Later
steps use the earlier ones: mutant needs specs worth mutating, and
property tests are easier to trust once mutant shows what the examples
miss.

1. **Coverage gates.** Turn on branch coverage and set overall and per-file
   minimums at or just below the measured figures, only when `CI` is set
   so local runs report without failing. Write the totals to the CI job
   summary from `coverage/.last_run.json`.
2. **RuboCop.** Add `rubocop-performance`, `rubocop-rspec` and, for a gem,
   `rubocop-yard`, with `NewCops: enable`. Generate `.rubocop_todo.yml`
   with `--auto-gen-config --auto-gen-only-exclude --no-exclude-limit
   --no-auto-gen-timestamp`, so existing offences are listed by file rather
   than hidden by raised limits, and add `inherit_mode: merge: [Exclude]`
   so the generated file's exclusions add to `.rubocop.yml`'s instead of
   replacing them. Shrink that file over later pull requests.
3. **bundler-audit.** A job running `bundle exec bundle-audit check
   --update` on pull requests, on pushes to the default branch and on a
   weekly schedule, since advisories appear without any code changing.
4. **Mutation testing.** Read [references/mutant.md](references/mutant.md)
   first. Kill the survivors in the full run before making the CI job
   blocking.
5. **Property-based tests** for parsers, URL and query building, and
   security boundaries such as redirect and credential handling. Read
   [references/property-tests.md](references/property-tests.md).
6. **Quality reports.** An advisory RubyCritic and debride job. Read
   [references/quality-reports.md](references/quality-reports.md).
7. **YARD.** `bundle exec yard stats --list-undoc` lists undocumented
   public methods; `rubocop-yard` checks the tags that exist.

Use `repo-ci` where available for any new workflow, so actions are locked
to commits resolved from their release tags.
[assets/ci-jobs.yml](assets/ci-jobs.yml) has the mutant and quality jobs,
with `TAG` where each action's release tag goes.

## Prove each check works

A check that passes on broken code is worse than none: it reassures. For
every new spec, property or gate, break the code it guards, such as by
removing an escape, a `downcase` or a credential check, and confirm it
fails, then restore the code. Report which break each check caught.

When a property or mutant finds a bug, fix it in its own commit with an
example-based regression spec, ahead of the commit that adds the property.
Each commit should pass on its own.

## Look where these tools are blind

The tools judge the specs they are given. These gaps hid real bugs:

- **Stubs that match any request.** A WebMock stub without `.with(headers:
  ...)` passes whether or not credentials are sent. For each code path
  that should authenticate, assert the `Authorization` header in at least
  one spec, including paths that bypass the main HTTP client.
- **Path segments left raw.** Interpolating a caller's value into a URL
  path lets `../` reach another resource. Probe each interpolated value
  with `../` and `?`, and escape it with `ERB::Util.url_encode`, which
  escapes `/` and writes a space as `%20`. `CGI.escape` writes a space as
  `+`, which a path reads as a plus sign.
- **Behaviour that works by accident.** rest-client turns a `:params`
  header into a query string, so `get(url, params: {...})` works even where
  the second argument is meant to be headers. The logged URL then lacks
  the query. Build the query into the URL.

## Keep lockfile changes honest

Review `Gemfile.lock` after every `bundle install` or `bundle update`.
Revert churn the change did not need: a platform-specific gem variant such
as `prism (x.y.z-x86_64-linux-gnu)` that other platforms cannot install, or
a rewritten `BUNDLED WITH` version. When a tool's dependencies conflict
with the bundle, as debride's `prism ~> 1.7` does with prism 2, keep it
out of the bundle rather than pinning the bundle back.

## Report

Give, per pull request: the tool, its starting measurement, the gate or
configuration chosen and why, what the tool found and how each finding
was fixed or recorded, the deliberate breaks each new check caught, and
the checks run with their results. Say which jobs should become required
status checks once they have reported on the default branch; adding them
is the user's decision.
