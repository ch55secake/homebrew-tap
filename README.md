# homebrew-tap

Personal Homebrew tap for command-line tools and macOS apps published by
[ch55secake](https://github.com/ch55secake).

<!-- BEGIN CAELUM PACKAGES -->
## Install

Use the package names below to install directly from the tap. For example,
on Apple silicon Macs, install the Caelum app and CLI separately:

```sh
brew install --cask ch55secake/tap/caelum
brew install ch55secake/tap/caelum-cli
```

<!-- END CAELUM PACKAGES -->

## Casks

| Cask | Description | Requirements | Upstream |
| --- | --- | --- | --- |
| `caelum` | Local-first AI coding workspace | macOS Ventura or later, Apple silicon | [caelurium/caelum](https://github.com/caelurium/caelum) |
| `concerta` | Keep your Mac and display awake from the menu bar | macOS Ventura or later, Apple silicon or Intel | [ch55secake/concerta](https://github.com/ch55secake/concerta) |
| `helios` | Monitor developer workloads by project and worktree | macOS Golden Gate or later, Apple silicon | [ch55secake/helios](https://github.com/ch55secake/helios) |
| `vela` | View GitHub notifications in the menu bar | macOS Ventura or later, Apple silicon or Intel | [ch55secake/vela](https://github.com/ch55secake/vela) |

Vela requires a GitHub classic personal access token with the `notifications` scope.

Caelum, Concerta, and Vela are not notarized by Apple. If macOS blocks the first
launch, go to **System Settings → Privacy & Security → Open Anyway**.

## Formulae

| Formula | Description | Upstream |
| --- | --- | --- |
| `apollo` | Dashboarding TUI using Prometheus as a data source | [ch55secake/apollo](https://github.com/ch55secake/apollo) |
| `augur` | Monitor SSH connections and terminate sessions with unrecognized keys | [ch55secake/augur](https://github.com/ch55secake/augur) |
| `boatr` | Command-line interface for Boat sandboxes | [caelurium/boat-cli-rs](https://github.com/caelurium/boat-cli-rs) |
| `caelum-cli` | Command-line interface for the Caelum coding workspace | [caelurium/caelum](https://github.com/caelurium/caelum) |
| `conflux` | Publish GitHub releases and track Homebrew distribution | [ch55secake/conflux](https://github.com/ch55secake/conflux) |
| `convoy` | Orchestrate multiple Alpine Linux containers and tasks | [ch55secake/convoy](https://github.com/ch55secake/convoy) |
| `glance` | TUI dashboard for managing GitHub pull requests | [ch55secake/glance](https://github.com/ch55secake/glance) |
| `inforest` | Git worktrees for people and coding agents | [ch55secake/infinite-forest](https://github.com/ch55secake/infinite-forest) |
| `nova` | Distributed build engine for personal compute fleets | [ch55secake/nova](https://github.com/ch55secake/nova) |
| `orbit` | Terminal-native mission control for your servers | [ch55secake/orbit](https://github.com/ch55secake/orbit) |
| `symphony` | Auditable terminal coding-agent harness | [ch55secake/symphony](https://github.com/ch55secake/symphony) |
| `tachyon` | Bootstrap GitHub repositories with consistent defaults | [ch55secake/tachyon](https://github.com/ch55secake/tachyon) |

Augur currently provides a macOS arm64 binary and Linux arm64/amd64 binaries;
Intel macOS is not supported by the upstream release.

## Maintainer Notes

Formulae and casks use immutable GitHub release assets and SHA-256 checksums.
When an upstream project publishes a new release, update its package with the
new version, platform assets, and checksums, then run:

```sh
brew audit --new --strict --online --tap ch55secake/tap
brew style ch55secake/tap
```
