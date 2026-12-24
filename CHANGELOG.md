# Changelog

[![SemVer 2.0.0][📌semver-img]][📌semver] [![Keep-A-Changelog 1.0.0][📗keep-changelog-img]][📗keep-changelog]

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog][📗keep-changelog],
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html),
and [yes][📌major-versions-not-sacred], platform and engine support are part of the [public API][📌semver-breaking].
Please file a bug if you notice a violation of semantic versioning.

[📌semver]: https://semver.org/spec/v2.0.0.html
[📌semver-img]: https://img.shields.io/badge/semver-2.0.0-FFDD67.svg?style=flat
[📌semver-breaking]: https://github.com/semver/semver/issues/716#issuecomment-869336139
[📌major-versions-not-sacred]: https://tom.preston-werner.com/2022/05/23/major-version-numbers-are-not-sacred.html
[📗keep-changelog]: https://keepachangelog.com/en/1.0.0/
[📗keep-changelog-img]: https://img.shields.io/badge/keep--a--changelog-1.0.0-FFDD67.svg?style=flat

## [Unreleased]

### Added

### Changed

### Deprecated

### Removed

### Fixed

### Security

## [2.0.26] - 2026-12-24

- TAG: [v2.0.26][2.0.26t]
- COVERAGE: 99.70% -- 335/336 lines in 11 files
- BRANCH COVERAGE: 96.51% -- 83/86 branches in 11 files
- 98.48% documented

### Added

- kettle-jem-template-20261214-001 - Templating now adds new template defaults to `patterns` and `license_eye.dependency_licenses` in `.structuredmerge/kettle-jem.yml`, keeps project-added items, and drops only items the template itself removed (tracked under `config_defaults` in `.structuredmerge/kettle-jem.lock`). Empty `.github/FUNDING.yml` platform values (`open_collective`, `ko_fi`, `liberapay`, `buy_me_a_coffee`) are filled from configured funding values; existing values are never overwritten.

### Changed

- [kc] kettle-jem/template: updated 16 project files since the last release:
  - code and tests (1)
  - configuration (2)
  - dependencies (11)
  - other (1)
  - workflows (1)

- kettle-jem-template-20261215-001 - Default CI platforms to Linux for projects without a platform selection; macOS and Windows can be enabled in kettle-jem configuration.
- kettle-jem-template-20261216-002 - Duel performance regression guards are now enabled by default for `full`-profile gems (opt out with `workflows.duel: false`), seeding a starter `duel/boot_duel.rb` (`duel_process` using `code:` for Duel 0.4.0+) when no `duel/**/*_duel.rb` benchmarks exist yet; existing projects with custom `duel_process` benchmarks should rename `ruby:` to `code:` for Duel 0.4.0.

### Fixed

- kettle-jem-template-20261216-001 - `README.md` templating removes a stale duplicate `## 🦷 FLOSS Funding` section (with its dangling `OPENCOLLECTIVE-ORGANIZATIONS:END` marker and duplicate `[kettle-readme-backers]` reference) left by kettle-jem 8.0.0, and separates headings glued to a closing HTML tag so they are recognized.
- kettle-jem-template-20261217-001 - Copyright notices (`LICENSE.md` and related files) collapse author name aliases from kettle-jem's packaged defaults even when this project's `.structuredmerge/kettle-jem.yml` predates them, removing duplicate holder lines for the same person.
- kettle-jem-template-20261222-001 - `.gitignore` now ignores `Gemfile.local.lock` unanchored at any depth so local-path Bundler lockfiles in standalone gems and monorepo subgems are not accidentally committed.
- kettle-jem-template-20261223-001 - Ignore Combustion internal application test logs.

## [2.0.25] - 2026-12-15

- TAG: [v2.0.25][2.0.25t]
- COVERAGE: 99.70% -- 335/336 lines in 11 files
- BRANCH COVERAGE: 96.51% -- 83/86 branches in 11 files
- 98.48% documented

### Changed

- [kc] kettle-jem/template: updated 13 project files since the last release:
  - code and tests (1)
  - dependencies (7)
  - documentation (2)
  - other (3)

- kettle-jem-template-20261212-003 - Update the generated Discord notifier workflow to pin sarisia/actions-status-discord v1.17.0.

### Fixed

- kettle-jem-template-20261212-004 - Refresh the appraisal-root lockfile after templating changes direct sibling wiring so release tooling can find the locked nomono bootstrap gem.

- kettle-jem-template-20261212-005 - Generated `Appraisal.root.gemfile` now declares `gem "nomono"` outside the env-gated direct-sibling block (guarded by `!respond_to?(:generator_only)` and skipped below Ruby 3.2, nomono's own floor), so Bundler keeps nomono registry-locked in `Appraisal.root.gemfile.lock` across rewrites in every env while old-Ruby compatibility lanes can still bundle; previously the first plain-env `bundle` run dropped it and release bootstrap isolation failed with `Cannot isolate Gemfile bootstrap "nomono"`.

- kettle-jem-template-20261212-006 - Generated `Appraisal.root.gemfile` loads `gemfiles/modular/templating.gemfile` under plain Bundler (`bundle check`/`install`/`update`) when `K_JEM_TEMPLATING=true` or `STRUCTUREDMERGE_DEV` is set, not only inside `generator_only`, so unreleased StructuredMerge siblings resolve outside Appraisal generation.

- kettle-jem-template-20261213-001 - `.gitignore` no longer ignores the main `Gemfile.lock`: templating removes legacy `Gemfile.lock`, `/Gemfile.lock`, and `**/Gemfile.lock` rules, because the lockfile must be committed.

- kettle-jem-template-20261213-002 - Direct-sibling Gemfile wiring now covers sibling gems checked out in a directory with a different name (for example the `ruby-openid` gem in `ruby-openid2/`), passing nomono a `subdirs:` map, so the family `*_DEV` variable resolves them locally.

## [2.0.24] - 2026-12-12

- TAG: [v2.0.24][2.0.24t]
- COVERAGE: 99.70% -- 335/336 lines in 11 files
- BRANCH COVERAGE: 96.51% -- 83/86 branches in 11 files
- 98.48% documented

### Added

- kettle-jem-template-20261206-002 - New optional `templates.include` / `templates.exclude` config keys layer durable per-project deviations over the template profile's default entries; both are re-applied on every templating run. Typical use: monorepos that lint at the root can exclude member RuboCop configs (`exclude: [.rubocop, .rubocop.yml, .rubocop_rspec.yml]`) without the profile sync restoring them.

### Changed

- [kc] kettle-jem/template: updated 34 project files since the last release:
  - code and tests (1)
  - dependencies (26)
  - documentation (2)
  - other (2)
  - workflows (3)

- kettle-jem-template-20261206-001 - The modular templating Gemfile now admits `tree_sitter_language_pack` 2.x
  (default requirements `"< 3", ">= 1.16.2"`, was `"~> 1.16", ">= 1.16.2"`), so bundles resolve the TSLP 2.0 alef-generated native binding; TSLP 2.0 requires Ruby >= 3.3, so older Rubies keep resolving 1.x.
- kettle-jem-template-20261207-001 - Documented the changelog and release policy in `AGENTS.md`: user-facing changes require an `## [Unreleased]` entry in `CHANGELOG.md` in the same PR (added via `bundle exec kettle-changelog --add-unreleased-entry`, the only approved method), purely internal changes need no entry, and no release should be proposed or cut when `## [Unreleased]` is empty.
- kettle-jem-template-20261210-003 - Gated `.github/workflows/platforms.yml` pull requests (macOS and Windows) on branch names (`platforms/*`, `macos/*`, `windows/*`, `feature/release*`) or `Release ` PR titles — matching JRuby and TruffleRuby workflows — and documented the branch conventions in `CONTRIBUTING.md`.

### Fixed

- kettle-jem-template-20261207-002 - Direct-sibling dependency blocks in generated `Gemfile`s indent the nomono bootstrap consistently with the enclosing `if` block; previously only its first line inherited indentation and the rest rendered flush-left, producing `Layout/IndentationConsistency` and `Layout/CommentIndentation` findings.

- kettle-jem-template-20261207-003 - Generated `gemfiles/modular/templating.gemfile` aligns the TSLP requirement branch with the project layout style (indented bodies, aligned `else`/`end`, no space inside hash braces).

- kettle-jem-template-20261207-004 - Generated `gemfiles/modular/style_local.gemfile` no longer ends its `local_gem_requirements` hash with a trailing comma (`Style/TrailingCommaInHashLiteral`).

- kettle-jem-template-20261207-005 - Generated `.simplecov` uses `SimpleCov::Configuration.method_defined?(:cover)`, satisfying RuboCop's `Style/ModuleMemberExistenceCheck`.

- kettle-jem-template-20261209-001 - Materialized every Ruby-series bucket and transitive modular gemfile referenced by static modular loaders (`gemfiles/modular/x_std_libs.gemfile`, `gemfiles/modular/rspec.gemfile`, `gemfiles/modular/runtime_heads.gemfile`, etc.), preventing Dependabot `dependency_file_not_found` errors on static `eval_gemfile` scans.

- kettle-jem-template-20261210-001 - Updated `.github/workflows/perf.yml` to pass HEAD's exact version-file Ruby (`steps.baseline.outputs.head_ruby`) to `setup-ruby-flash`, preventing Duel `c.ruby = :version_file` mismatches from floating minor caches or `mise.toml` task lines.

- kettle-jem-template-20261210-002 - Generated env-switched direct-sibling `eval_nomono_gems` wiring into `Appraisal.root.gemfile` (guarded by `!respond_to?(:generator_only)` so Appraisal2 skips it), allowing Bundler updates on `Appraisal.root.gemfile` to resolve unreleased sibling gems when `<FAMILY>_DEV` is set.

- kettle-jem-template-20261212-001 - License links in generated `LICENSE.md` and `README.md` percent-encode spaces in license file names (e.g. `Apache%20Software%20License%202.0.md`); raw spaces made the link target an invalid URI and crashed `rake yard` via `yard-relative_markdown_links`.

- kettle-jem-template-20261212-002 - The generated gemspec packages the RBS signature at `sig/<entrypoint_require>.rbs`, the path kettle-jem writes it to; gems whose name differs from their entrypoint (e.g. `ruby-openid` -> `openid`) no longer silently drop the signature from the package.

## [2.0.23] - 2026-12-06

- TAG: [v2.0.23][2.0.23t]
- COVERAGE: 99.70% -- 335/336 lines in 11 files
- BRANCH COVERAGE: 96.51% -- 83/86 branches in 11 files
- 98.48% documented

### Changed

- [kc] kettle-jem/template: updated 27 project files since the last release:
  - code and tests (1)
  - dependencies (10)
  - other (2)
  - workflows (14)

- kettle-jem-template-20261204-002 - Gated the `AGENTS.md` `autoload` loading
  guidance on Ruby `>= 3.2` (and single-threaded CLIs), recommending eager `require_relative` (`require` on `< 1.9.2`) for multi-threaded `< 3.2` or TruffleRuby libraries.

## [2.0.22] - 2026-12-04

- TAG: [v2.0.22][2.0.22t]
- COVERAGE: 99.70% -- 335/336 lines in 11 files
- BRANCH COVERAGE: 96.51% -- 83/86 branches in 11 files
- 98.48% documented

### Changed

- [kc] kettle-jem/template: updated 12 project files since the last release:
  - code and tests (1)
  - dependencies (9)
  - other (2)

- kettle-jem-template-20261204-001 - Documented the `autoload` library-loading
  convention and the `kettle-jem`-managed `version.rb` `require_relative` exception in `AGENTS.md`.

## [2.0.21] - 2026-12-04

- TAG: [v2.0.21][2.0.21t]
- COVERAGE: 99.70% -- 335/336 lines in 11 files
- BRANCH COVERAGE: 96.51% -- 83/86 branches in 11 files
- 98.48% documented

### Changed

- [kc] kettle-jem/template: updated 4 project files since the last release:
  - dependencies (3)
  - other (1)

## [2.0.20] - 2026-12-03

- TAG: [v2.0.20][2.0.20t]
- COVERAGE: 99.70% -- 335/336 lines in 11 files
- BRANCH COVERAGE: 96.51% -- 83/86 branches in 11 files
- 98.48% documented

### Added

- Selectable `parser:` option on `Token::Resolver::Config` (`:parslet` default, `:scanner` opt-in compiled `Regexp` scanner)

### Changed

- Restore PEG (`parser: :parslet`) as the default backend with zero-copy `pre`-delimiter byte-index skipping so plain prose is skipped in C while candidate tokens are parsed by Parslet

## [2.0.19] - 2026-12-03

- TAG: [v2.0.19][2.0.19t]
- COVERAGE: 99.67% -- 304/305 lines in 11 files
- BRANCH COVERAGE: 98.63% -- 72/73 branches in 11 files
- 98.41% documented

### Added

- kettle-jem-template-20261025-001 - Duel performance regression guards: the
  Perf workflow compares each pull request, each push to main, and, on a
  schedule, the last release, and `rake duel` compares local changes, with
  the benchmarks in `duel/`.

### Changed

- Replace per-character Parslet scanning in `Token::Resolver::Document` with a compiled `Regexp` scanner (keeping Parslet as a `RegexpError` fallback), cutting parse+resolve CPU time by ~100× and allocations by ~80×
- [kc] kettle-jem/template: updated 19 project files since the last release:
  - code and tests (1)
  - dependencies (10)
  - documentation (1)
  - other (3)
  - workflows (4)

- kettle-jem-template-20261203-007 - Split non-Linux CI lanes (macOS and
  Windows) out of `.github/workflows/current.yml` into `.github/workflows/platforms.yml`
  (with `fail-fast: false`) so macOS runner starvation does not turn the Current MRI badge red.

## [2.0.18] - 2026-12-03

- TAG: [v2.0.18][2.0.18t]
- COVERAGE: 100.00% -- 267/267 lines in 11 files
- BRANCH COVERAGE: 100.00% -- 64/64 branches in 11 files
- 98.39% documented

### Changed

- [kc] kettle-jem/template: updated 25 project files since the last release:
  - code and tests (1)
  - configuration (1)
  - dependencies (9)
  - documentation (3)
  - other (7)
  - workflows (4)

- kettle-jem-template-20261203-002 - Updated `CODE_OF_CONDUCT.md` and README
  badges from Contributor Covenant 2.1 to Contributor Covenant 3.0.
- kettle-jem-template-20261203-004 - Development Gemfiles now pass
  `relative_paths: true` to `nomono` (`>= 1.1.20`) so sibling `Gemfile.lock`
  PATH remotes stay relative and checkout-independent.
- kettle-jem-template-20261203-006 - Trimmed generated `AGENTS.md` to ~4k
  characters by removing duplicate sections, a hardcoded local path, and
  IDE-specific tool names.

### Removed

- kettle-jem-template-20261203-005 - Removed retired Tidelift funding links
  and badges; `SECURITY.md` now directs vulnerability reports to GitHub Private
  Vulnerability Reporting.

## [2.0.17] - 2026-11-27

- TAG: [v2.0.17][2.0.17t]
- COVERAGE: 100.00% -- 267/267 lines in 11 files
- BRANCH COVERAGE: 100.00% -- 64/64 branches in 11 files
- 98.39% documented

### Changed

- [kc] kettle-jem/prepare: updated 17 project files since the last release:
  - dependencies (17)

- [kc] kettle-jem/template: updated 17 project files since the last release:
  - code and tests (2)
  - dependencies (8)
  - other (4)
  - workflows (3)

## [2.0.16] - 2026-10-29

- TAG: [v2.0.16][2.0.16t]
- COVERAGE: 100.00% -- 267/267 lines in 11 files
- BRANCH COVERAGE: 100.00% -- 64/64 branches in 11 files
- 98.39% documented

### Changed

- [kc] kettle-jem/prepare: updated 10 project files:
  - configuration (1)
  - dependencies (9)

- [kc] kettle-jem/template: updated 7 project files:
  - code and tests (1)
  - dependencies (2)
  - documentation (1)
  - other (2)
  - workflows (1)

## [2.0.15] - 2026-10-25

- TAG: [v2.0.15][2.0.15t]
- COVERAGE: 100.00% -- 267/267 lines in 11 files
- BRANCH COVERAGE: 100.00% -- 64/64 branches in 11 files
- 98.39% documented

### Changed

- [kc] kettle-jem/prepare: updated 20 project files:
  - dependencies (20)

- [kc] kettle-jem/template: updated 11 project files:
  - code and tests (2)
  - dependencies (2)
  - documentation (1)
  - other (1)
  - workflows (5)

## [2.0.14] - 2026-10-16

- TAG: [v2.0.14][2.0.14t]
- COVERAGE: 100.00% -- 267/267 lines in 11 files
- BRANCH COVERAGE: 100.00% -- 64/64 branches in 11 files
- 98.39% documented

### Changed

- [kc] kettle-jem/prepare: updated 8 project files:
  - configuration (1)
  - dependencies (7)

- [kc] kettle-jem/template: updated 20 project files:
  - code and tests (1)
  - documentation (1)
  - other (1)
  - workflows (17)

## [2.0.13] - 2026-10-10

- TAG: [v2.0.13][2.0.13t]
- COVERAGE: 100.00% -- 267/267 lines in 11 files
- BRANCH COVERAGE: 100.00% -- 64/64 branches in 11 files
- 98.39% documented

### Changed

- [kc] kettle-jem/prepare: updated 12 project files:
  - dependencies (12)

- [kc] kettle-jem/template: updated 6 project files:
  - code and tests (1)
  - dependencies (1)
  - documentation (1)
  - other (2)
  - workflows (1)

## [2.0.12] - 2026-09-28

- TAG: [v2.0.12][2.0.12t]
- COVERAGE: 100.00% -- 267/267 lines in 11 files
- BRANCH COVERAGE: 100.00% -- 64/64 branches in 11 files
- 98.39% documented

### Added

- kettle-jem-template-20260913-001 - Templating now also surfaces a review
  entry in `dependency_conflicts.resolve` when a direct development
  dependency doesn't support one or more of this project's declared
  `engines:` and has no template-managed modular home (e.g. `sqlite3` on
  `jruby`). Review each entry and pick a resolution per the project's own
  engine support needs.

### Changed

- [kc] kettle-jem/prepare: updated 12 project files:
  - dependencies (12)

- [kc] kettle-jem/template: updated 22 project files:
  - code and tests (2)
  - dependencies (1)
  - other (1)
  - workflows (18)

## [2.0.11] - 2026-09-14

- TAG: [v2.0.11][2.0.11t]
- COVERAGE: 100.00% -- 267/267 lines in 11 files
- BRANCH COVERAGE: 100.00% -- 64/64 branches in 11 files
- 98.39% documented

### Changed

- [kc] kettle-jem/prepare: updated 10 project files:
  - dependencies (10)

- [kc] kettle-jem/template: updated 4 project files:
  - code and tests (1)
  - dependencies (2)
  - other (1)

## [2.0.10] - 2026-08-28

- TAG: [v2.0.10][2.0.10t]
- COVERAGE: 100.00% -- 267/267 lines in 11 files
- BRANCH COVERAGE: 100.00% -- 64/64 branches in 11 files
- 98.39% documented

### Changed

- [kc] kettle-jem/prepare: updated 12 project files:
  - configuration (1)
  - dependencies (11)

- [kc] kettle-jem/template: updated 8 project files:
  - code and tests (1)
  - configuration (1)
  - dependencies (1)
  - documentation (2)
  - other (3)

## [2.0.9] - 2026-08-03

- TAG: [v2.0.9][2.0.9t]
- COVERAGE: 99.62% -- 265/266 lines in 11 files
- BRANCH COVERAGE: 100.00% -- 64/64 branches in 11 files
- 98.39% documented

### Fixed

- kettle-jem-template-20260802-001 - Devcontainer JSON files now merge as JSONC,
  preserving comments and trailing commas during template updates.

- Refresh kettle-family with nomono in the templating workflow.

## [2.0.8] - 2026-08-01

- TAG: [v2.0.8][2.0.8t]
- COVERAGE: 99.62% -- 265/266 lines in 11 files
- BRANCH COVERAGE: 100.00% -- 64/64 branches in 11 files
- 96.77% documented

### Changed

- kettle-jem-template-20260801-001 - Generated README gem dashboard links now
  use ClickGems instead of BestGems.

### Fixed

- kettle-jem-template-20260801-002 - Generated RSpec helpers now normalize
  managed configuration block bindings structurally, preventing mixed block
  parameter names from producing invalid configuration after a merge.
- kettle-jem-template-20260801-003 - Generated project metadata and
  documentation now normalize configured underscore hostnames to valid
  hyphenated hostnames.
- kettle-jem-template-20260801-004 - Generated organization README logos now
  use GitHub's stable organization avatar endpoint instead of assuming a
  matching Galtzo-hosted asset exists.

## [2.0.7] - 2026-07-31

- TAG: [v2.0.7][2.0.7t]
- COVERAGE: 99.62% -- 265/266 lines in 11 files
- BRANCH COVERAGE: 100.00% -- 64/64 branches in 11 files
- 96.77% documented

### Added

### Fixed

- kettle-jem-template-20260728-004 - Generated dep-heads workflows now use the
  setup-ruby Bundler install path for direct appraisal Gemfiles, avoiding rv
  lockfile parser failures on Git and path dependencies.
- kettle-jem-template-20260728-005 - VersionGem bootstrap now creates the
  missing canonical version spec when a project only has shim namespace version
  specs.
- kettle-jem-template-20260730-001 - Gemspec package file enumeration now runs
  relative to the gemspec directory, so release package contents stay correct
  even when the gemspec is loaded from another working directory.

## [2.0.6] - 2026-07-28

- TAG: [v2.0.6][2.0.6t]
- COVERAGE: 99.62% -- 265/266 lines in 11 files
- BRANCH COVERAGE: 100.00% -- 64/64 branches in 11 files
- 96.77% documented

### Added

- kettle-jem-template-20260726-001 - Projects now include YARD lint
  configuration and documentation dependencies so documentation issues fail
  before generated docs are refreshed.

- kettle-jem-template-20260727-001 - Spec harness documentation now lists the
  RSpec helpers provided by `kettle-test`.

### Changed

- kettle-jem-template-20260725-001 - Release pull request branches beginning
  with `feature/release` now run JRuby and TruffleRuby workflows.
- kettle-jem-template-20260725-002 - Version specs now use `anonymous_loader` to
  cover `version.rb` without redefining constants, or are removed when version
  specs are not managed for the project.

- kettle-jem-template-20260728-001 - Generated Ruby workflows now use clearer
  setup-ruby-flash planning and can prepare appraisal-only jobs without
  installing the main Gemfile bundle.

### Fixed

- kettle-jem-template-20260726-002 - Generated version files now document their
  version namespace and constants, reducing warning-only YARD lint output.

- kettle-jem-template-20260726-003 - Coverage upload steps now treat Coveralls,
  QLTY, and Codecov as optional, so provider outages do not fail CI when local
  coverage thresholds still pass.
- kettle-jem-template-20260728-002 - Generated RuboCop configs now ignore the
  same `gemfiles/vendor/bundle` tree as `.gitignore`, so vendored dependency
  installs are not reported as project lint debt.
- kettle-jem-template-20260728-003 - Generated dep-heads workflows now run
  TruffleRuby jobs with current RubyGems and Bundler, avoiding setup failures
  before the test suite starts.

## [2.0.5] - 2026-07-21

- TAG: [v2.0.5][2.0.5t]
- COVERAGE: 99.62% -- 265/266 lines in 11 files
- BRANCH COVERAGE: 100.00% -- 64/64 branches in 11 files
- 93.55% documented

### Changed

- kettle-jem-template-20260716-002 - Generated gemspec manifests now ship fewer
  repository-only files by default to reduce downstream distro packaging churn.

- kettle-jem-template-20260720-002 - Generated development Gemfiles now use the
  released `tree_sitter_language_pack` gem 1.13.3 or newer by default.
- kettle-jem-template-20260720-003 - Generated StructuredMerge Git diff driver
  config now uses the installed `smorg-rb` Ruby driver name.
- kettle-jem-template-20260720-005 - Generated README Support & Community rows
  now include a RubyForum help badge.

## [2.0.4] - 2026-07-01

- TAG: [v2.0.4][2.0.4t]
- COVERAGE: 99.62% -- 265/266 lines in 11 files
- BRANCH COVERAGE: 98.46% -- 64/65 branches in 11 files
- 93.55% documented

### Fixed

- Package configured license files in gem release file lists.

## [2.0.3] - 2026-06-21

- TAG: [v2.0.3][2.0.3t]
- COVERAGE: 99.62% -- 265/266 lines in 11 files
- BRANCH COVERAGE: 98.46% -- 64/65 branches in 11 files
- 93.55% documented

### Added

- Added support for JRuby 10.1 and TruffleRuby 34.0.

### Changed

- Retemplated project metadata and CI/development automation with `kettle-jem` v7.0.0.

### Fixed

- Corrected OpenCollective funding metadata to use the `kettle-dev` collective.

## [2.0.2] - 2026-06-10

- TAG: [v2.0.2][2.0.2t]
- COVERAGE: 100.00% -- 265/265 lines in 10 files
- BRANCH COVERAGE: 100.00% -- 64/64 branches in 10 files
- 93.55% documented

### Fixed

- Updated generated project metadata links to use the migrated `kettle-dev`
  GitHub organization.

## [2.0.1] - 2026-05-31

- TAG: [v2.0.1][2.0.1t]
- COVERAGE: 100.00% -- 265/265 lines in 10 files
- BRANCH COVERAGE: 100.00% -- 64/64 branches in 10 files
- 93.55% documented

### Added

- Added StructuredMerge git diff driver config and local `.gitattributes`
  entries generated by the current kettle-jem template.

### Changed

- Refreshed kettle-jem-managed project files, migrated template config to
  `.structuredmerge/kettle-jem.yml`, and updated local development tooling
  dependencies including `kettle-dev` 2.0.6 and `nomono` 1.0.2.

### Fixed

- Fixed generated documentation URLs that incorrectly pointed at a monorepo
  `gems/token-resolver` path.

## [2.0.0] - 2026-05-27

- TAG: [v2.0.0][2.0.0t]
- COVERAGE: 100.00% -- 265/265 lines in 10 files
- BRANCH COVERAGE: 100.00% -- 64/64 branches in 10 files
- 93.55% documented

### Added

- **New CI workflows** — Expanded Ruby/engine matrix coverage:
  - `jruby.yml` — JRuby CI workflow
  - `ruby-3.4.yml` — Ruby 3.4 CI workflow
  - `templating.yml` — Templating CI workflow
  - `truffleruby-23.1.yml`, `truffleruby-23.2.yml`, `truffleruby-24.2.yml`, `truffleruby-25.0.yml` — TruffleRuby version-pinned CI workflows
  - Renamed `legacy.yml` → `ruby-3.2.yml` and `supported.yml` → `ruby-3.3.yml` for consistency
- **Dev binaries** — New developer/tooling scripts in `bin/`: `ast-merge-recipe`, `kettle-gh-release`, `kettle-jem`, `print_matches`, `rbts`, `unparser`
- **Modular gemfiles** — Added `coverage_local.gemfile`, `style_local.gemfile`, `templating.gemfile`, `templating_local.gemfile`, and recording gemfiles for local-path sibling gem development
- **Dev container setup** — Added `devcontainer/scripts/setup-tree-sitter.sh` for Tree-sitter native library installation
- **mise environment management** — Added `mise.toml` for ENV-driven local development configuration; migrated from `.envrc`-only approach to mise + dotenvy
- **Template freeze markers** — Added `kettle-jem:freeze` / `kettle-jem:unfreeze` markers in `token-resolver.gemspec` to preserve custom sections across template runs
- **`.gemrc`** — Added project-level gem configuration file
- **`.rubocop_rspec.yml`** — Added RSpec-specific RuboCop configuration
- **GitHub Copilot instructions** — Added `.github/COPILOT_INSTRUCTIONS.md`
- **License texts** — Added `AGPL-3.0-only.md` and `PolyForm-Small-Business-1.0.0.md`

### Changed

- **BREAKING: License changed from MIT to AGPL-3.0-only OR PolyForm-Small-Business-1.0.0** — `spec.licenses` updated in gemspec; license files, README badges, and compatibility metadata updated accordingly
- **`kettle-dev`** development dependency bumped from `~> 1.2` to `~> 2.0`
- **`bundler-audit`** development dependency bumped from `~> 0.9.2` to `~> 0.9.3`
- **`appraisal2`** version constraint loosened from `~> 3.0, ~> 3.0.6` to `~> 3.0, >= 3.0.6`
- **Local dev wiring** — Switched from ad hoc monorepo paths to `nomono` Gemfile macros for sibling gem resolution in `style.gemfile` and related local gemfiles
- **Template dependency** — Updated from `jsonc-merge` to `json-merge` in `templating_local.gemfile`
- **Gemspec `homepage_uri`** — Hardcoded to `https://token-resolver.galtzo.com/` (was dynamically constructed with `tr`)
- **Skip unresolved-token scan for gemspec** — Added `.kettle-jem.yml` config to exclude `token-resolver.gemspec` from the token scan
- **CI: `codecov/codecov-action`** bumped from v5 to v6
- **CI: `marocchino/sticky-pull-request-comment`** bumped from v2 to v3
- **CI: `addressable`** (transitive dependency) bumped from 2.8.8 to 2.8.9
- **CI: `json`** (bundler group) bumped from 2.18.1 to 2.19.2
- **Dev container** — Updated `devcontainer.json` and `apt-install` scripts with improved tooling setup

### Removed

- **`LICENSE.txt`** — Replaced by `LICENSE.md`, `AGPL-3.0-only.md`, and `PolyForm-Small-Business-1.0.0.md`
- **Previous license options not included in the new dual-license set** — Removed retired license files such as `Big-Time-Public-License.md`

### Fixed

- **Typos** — Minor documentation/comment typo corrections in `BENCHMARK.md` and IDE configuration

### Security

- **`bundler-audit` ~> 0.9.3`** — Picked up latest security-advisory database and patch-level fixes

## [1.0.2] - 2026-02-22

- TAG: [v1.0.2][1.0.2t]
- COVERAGE: 98.13% -- 263/268 lines in 10 files
- BRANCH COVERAGE: 91.18% -- 62/68 branches in 10 files
- 96.77% documented

### Added

- **Benchmarking tools** — Performance comparison suite comparing `token-resolver` against simpler
  alternatives (`String#gsub` and `Kernel#sprintf`):
  - `benchmarks/comparison.rb` — Comprehensive benchmark script measuring iterations per second
    across four realistic scenarios (simple replacement, moderate complexity, high complexity,
    and large documents with sparse tokens)
  - `gemfiles/modular/benchmark/ips.gemfile` — Development dependency for `benchmark-ips` gem
  - Rake tasks: `rake bench:comparison` (run comparison), `rake bench:list` (list benchmarks),
    `rake bench:run` (run all benchmarks), `rake bench` (alias)
  - `BENCHMARK.md` — Results and analysis showing token-resolver is 100-3000x slower due to
    PEG parsing, validation, and AST building; includes guidance on when to use each approach
    and real-world performance context

## [1.0.1] - 2026-02-22

- TAG: [v1.0.1][1.0.1t]
- COVERAGE: 98.13% -- 263/268 lines in 10 files
- BRANCH COVERAGE: 91.18% -- 62/68 branches in 10 files
- 96.77% documented

### Added

- `Config#segment_pattern` option — a parslet character class constraining which characters
  are valid inside token segments (default: `"[A-Za-z0-9_]"`). This prevents false positive
  token matches against Ruby block parameters (`{ |x| expr }`), shell variable expansion
  (`${VAR:+val}`), and other syntax that structurally resembles tokens but contains spaces
  or punctuation in the "segments".
- `Resolve#resolve` now validates replacement keys against the config's `segment_pattern` and
  raises `ArgumentError` if a key contains characters that the grammar would never parse.

### Fixed

- **False positive token matches** — the grammar previously used `any` (match any character)
  for segment content, which allowed spaces, operators, and punctuation inside token segments.
  This caused Ruby block syntax like `{ |fp| File.exist?(fp) }` and shell expansion like
  `${CLASSPATH:+:$CLASSPATH}` to be incorrectly parsed as tokens. With multi-separator configs
  (`["|", ":"]`), the second `|` was reconstructed as `:` during `on_missing: :keep`
  roundtripping, silently corrupting source files. The grammar now uses
  `match(segment_pattern)` instead of `any`, limiting segments to word characters by default.

## [1.0.0] - 2026-02-21

- TAG: [v1.0.0][1.0.0t]
- COVERAGE: 97.67% -- 252/258 lines in 10 files
- BRANCH COVERAGE: 89.39% -- 59/66 branches in 10 files
- 96.72% documented

### Added

- Initial release

### Security

[Unreleased]: https://github.com/kettle-dev/token-resolver/compare/v2.0.26...HEAD
[2.0.26]: https://github.com/kettle-dev/token-resolver/compare/v2.0.25...v2.0.26
[2.0.26t]: https://github.com/kettle-dev/token-resolver/releases/tag/v2.0.26
[2.0.25]: https://github.com/kettle-dev/token-resolver/compare/v2.0.24...v2.0.25
[2.0.25t]: https://github.com/kettle-dev/token-resolver/releases/tag/v2.0.25
[2.0.24]: https://github.com/kettle-dev/token-resolver/compare/v2.0.23...v2.0.24
[2.0.24t]: https://github.com/kettle-dev/token-resolver/releases/tag/v2.0.24
[2.0.23]: https://github.com/kettle-dev/token-resolver/compare/v2.0.22...v2.0.23
[2.0.23t]: https://github.com/kettle-dev/token-resolver/releases/tag/v2.0.23
[2.0.22]: https://github.com/kettle-dev/token-resolver/compare/v2.0.21...v2.0.22
[2.0.22t]: https://github.com/kettle-dev/token-resolver/releases/tag/v2.0.22
[2.0.21]: https://github.com/kettle-dev/token-resolver/compare/v2.0.20...v2.0.21
[2.0.21t]: https://github.com/kettle-dev/token-resolver/releases/tag/v2.0.21
[2.0.20]: https://github.com/kettle-dev/token-resolver/compare/v2.0.19...v2.0.20
[2.0.20t]: https://github.com/kettle-dev/token-resolver/releases/tag/v2.0.20
[2.0.19]: https://github.com/kettle-dev/token-resolver/compare/v2.0.18...v2.0.19
[2.0.19t]: https://github.com/kettle-dev/token-resolver/releases/tag/v2.0.19
[2.0.18]: https://github.com/kettle-dev/token-resolver/compare/v2.0.17...v2.0.18
[2.0.18t]: https://github.com/kettle-dev/token-resolver/releases/tag/v2.0.18
[2.0.17]: https://github.com/kettle-dev/token-resolver/compare/v2.0.16...v2.0.17
[2.0.17t]: https://github.com/kettle-dev/token-resolver/releases/tag/v2.0.17
[2.0.16]: https://github.com/kettle-dev/token-resolver/compare/v2.0.15...v2.0.16
[2.0.16t]: https://github.com/kettle-dev/token-resolver/releases/tag/v2.0.16
[2.0.15]: https://github.com/kettle-dev/token-resolver/compare/v2.0.14...v2.0.15
[2.0.15t]: https://github.com/kettle-dev/token-resolver/releases/tag/v2.0.15
[2.0.14]: https://github.com/kettle-dev/token-resolver/compare/v2.0.13...v2.0.14
[2.0.14t]: https://github.com/kettle-dev/token-resolver/releases/tag/v2.0.14
[2.0.13]: https://github.com/kettle-dev/token-resolver/compare/v2.0.12...v2.0.13
[2.0.13t]: https://github.com/kettle-dev/token-resolver/releases/tag/v2.0.13
[2.0.12]: https://github.com/kettle-dev/token-resolver/compare/v2.0.11...v2.0.12
[2.0.12t]: https://github.com/kettle-dev/token-resolver/releases/tag/v2.0.12
[2.0.11]: https://github.com/kettle-dev/token-resolver/compare/v2.0.10...v2.0.11
[2.0.11t]: https://github.com/kettle-dev/token-resolver/releases/tag/v2.0.11
[2.0.10]: https://github.com/kettle-dev/token-resolver/compare/v2.0.9...v2.0.10
[2.0.10t]: https://github.com/kettle-dev/token-resolver/releases/tag/v2.0.10
[2.0.9]: https://github.com/kettle-dev/token-resolver/compare/v2.0.8...v2.0.9
[2.0.9t]: https://github.com/kettle-dev/token-resolver/releases/tag/v2.0.9
[2.0.8]: https://github.com/kettle-dev/token-resolver/compare/v2.0.7...v2.0.8
[2.0.8t]: https://github.com/kettle-dev/token-resolver/releases/tag/v2.0.8
[2.0.7]: https://github.com/kettle-dev/token-resolver/compare/v2.0.6...v2.0.7
[2.0.7t]: https://github.com/kettle-dev/token-resolver/releases/tag/v2.0.7
[2.0.6]: https://github.com/kettle-dev/token-resolver/compare/v2.0.5...v2.0.6
[2.0.6t]: https://github.com/kettle-dev/token-resolver/releases/tag/v2.0.6
[2.0.5]: https://github.com/kettle-dev/token-resolver/compare/v2.0.4...v2.0.5
[2.0.5t]: https://github.com/kettle-dev/token-resolver/releases/tag/v2.0.5
[2.0.4]: https://github.com/kettle-dev/token-resolver/compare/v2.0.3...v2.0.4
[2.0.4t]: https://github.com/kettle-dev/token-resolver/releases/tag/v2.0.4
[2.0.3]: https://github.com/kettle-dev/token-resolver/compare/v2.0.2...v2.0.3
[2.0.3t]: https://github.com/kettle-dev/token-resolver/releases/tag/v2.0.3
[2.0.2]: https://github.com/kettle-dev/token-resolver/compare/v2.0.1...v2.0.2
[2.0.2t]: https://github.com/kettle-dev/token-resolver/releases/tag/v2.0.2
[2.0.1]: https://github.com/kettle-dev/token-resolver/compare/v2.0.0...v2.0.1
[2.0.1t]: https://github.com/kettle-dev/token-resolver/releases/tag/v2.0.1
[2.0.0]: https://github.com/kettle-dev/token-resolver/compare/v1.0.2...v2.0.0
[2.0.0t]: https://github.com/kettle-dev/token-resolver/releases/tag/v2.0.0
[1.0.2]: https://github.com/kettle-dev/token-resolver/compare/v1.0.1...v1.0.2
[1.0.2t]: https://github.com/kettle-dev/token-resolver/releases/tag/v1.0.2
[1.0.1]: https://github.com/kettle-dev/token-resolver/compare/v1.0.0...v1.0.1
[1.0.1t]: https://github.com/kettle-dev/token-resolver/releases/tag/v1.0.1
[1.0.0]: https://github.com/kettle-dev/ast-merge/compare/e0e299cad6e6914d512845c71df6b7ac8009e5ac...v1.0.0
[1.0.0t]: https://github.com/kettle-dev/ast-merge/tags/v1.0.0
