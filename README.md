# homebrew-tap

Personal Homebrew tap for command-line tools and macOS apps published by
[ch55secake](https://github.com/ch55secake).

## Install

Install a formula directly without manually tapping the repository:

```sh
brew install ch55secake/tap/apollo
brew install ch55secake/tap/convoy
brew install ch55secake/tap/augur
brew install ch55secake/tap/glance
brew install ch55secake/tap/nova
brew install ch55secake/tap/orbit
brew install ch55secake/tap/symphony
```

## Concerta

Install the menu-bar app:

```sh
brew install --cask ch55secake/tap/concerta
```

Concerta is available for Apple silicon and Intel Macs. It is not notarized by
Apple; on first launch, macOS may require **System Settings → Privacy & Security
→ Open Anyway**. See the [releases](https://github.com/ch55secake/concerta/releases)
for the latest version and direct downloads. The tap checks for new releases
every six hours, validates new archives, and automatically merges the cask
version and checksum update.

## Vela

Install the GitHub notifications menu-bar app:

```sh
brew install --cask ch55secake/tap/vela
```

Vela is available for Apple silicon and Intel Macs. It requires a GitHub
classic personal access token with the `notifications` scope. Vela is not
notarized by Apple; on first launch, macOS may require **System Settings →
Privacy & Security → Open Anyway**. See the
[releases](https://github.com/ch55secake/vela/releases) for direct downloads.
The tap checks for new releases every six hours and automatically updates the
cask version and checksums.

<!-- BEGIN CAELUM PACKAGES -->
## Caelum

On Apple Silicon Macs, install the desktop app and standalone CLI separately:

```sh
brew install --cask ch55secake/tap/caelum
brew install ch55secake/tap/caelum-cli
```

Caelum is not notarized by Apple. After the first launch attempt, macOS may require
**System Settings → Privacy & Security → Open Anyway**. See the
[release guide](https://github.com/caelurium/caelum/blob/main/docs/releasing.md)
for direct downloads and installation details.
<!-- END CAELUM PACKAGES -->

## Formulae

| Formula | Description | Upstream |
| --- | --- | --- |
| `caelum-cli` | Command-line interface for the Caelum coding workspace | [caelurium/caelum](https://github.com/caelurium/caelum) |
| `apollo` | Dashboarding TUI using Prometheus as a data source | [ch55secake/apollo](https://github.com/ch55secake/apollo) |
| `convoy` | Orchestrate multiple Alpine Linux containers and tasks | [ch55secake/convoy](https://github.com/ch55secake/convoy) |
| `augur` | Monitor SSH connections and terminate sessions with unrecognized keys | [ch55secake/augur](https://github.com/ch55secake/augur) |
| `glance` | TUI dashboard for managing GitHub pull requests | [ch55secake/glance](https://github.com/ch55secake/glance) |
| `nova` | Distributed build engine for personal compute fleets | [ch55secake/nova](https://github.com/ch55secake/nova) |
| `orbit` | Terminal-native mission control for your servers | [ch55secake/orbit](https://github.com/ch55secake/orbit) |
| `symphony` | Auditable terminal coding-agent harness | [ch55secake/symphony](https://github.com/ch55secake/symphony) |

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
