# working-with-ruby

Adds and maintains code-quality tooling in a Ruby gem or application:
coverage gates, RuboCop with a generated exclusion file, bundler-audit, mutation testing
with mutant, property-based tests with Rantly, and advisory RubyCritic and
debride reports. Each tool goes in as its own pull request, gated from a
measured starting point, and each new check is shown to fail on broken
code before it is trusted.

The workflow and its traps come from bringing a small HTTP client gem from
no mutation testing to a blocking mutant job with no survivors, adding
property tests that found a redirect bug, and adding an advisory
RubyCritic job.

## Files

- [SKILL.md](SKILL.md): the adoption order, verification and blind spots.
- [references/mutant.md](references/mutant.md): configuration, how mutant
  selects specs, killing survivors, and the CI job.
- [references/property-tests.md](references/property-tests.md): Rantly
  setup, repeatable seeds, and writing properties.
- [references/quality-reports.md](references/quality-reports.md):
  RubyCritic compare mode and debride outside the bundle.
- [assets/mutant.yml](assets/mutant.yml): `.mutant.yml` template.
- [assets/property_helper.rb](assets/property_helper.rb): per-example
  seeding for Rantly properties.
- [assets/ci-jobs.yml](assets/ci-jobs.yml): mutant and quality jobs, with
  action tags left for repo-ci to resolve.
