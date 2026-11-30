# Richard's Homebrew tap

This tap distributes apps from [richard-better](https://github.com/richard-better), and casks and formulae for third-party apps that Homebrew doesn't carry.

## Switcheroo

Install [Switcheroo](https://github.com/richard-better/switcheroo/releases/latest) with:

```sh
brew install --cask richard-better/tap/switcheroo
```

Release metadata comes from [Switcheroo's release workflow](https://github.com/richard-better/switcheroo/actions/workflows/release.yml). The cask points to the same notarized ZIP used for direct downloads and automatic updates.

After publishing a Switcheroo release, run:

```sh
gh workflow run update.yml --repo richard-better/homebrew-tap -f cask=switcheroo
```

The workflow downloads the latest published release, verifies the ZIP and cask checksums, and commits `Casks/switcheroo.rb`. It uses this repository's GitHub token and needs no Apple credentials. To update a local checkout instead, run `scripts/update.sh` from its root.

## TrainStack Ride

Install [TrainStack Ride](https://github.com/richard-better/trainstack), the indoor cycling app, with one of:

```sh
brew install --cask richard-better/tap/trainstack-ride        # named releases
brew install --cask richard-better/tap/trainstack-ride@alpha  # every change to main
```

The two casks install the same app, so only one can be installed at a time. TrainStack's release workflows publish each build as a notarized Developer ID ZIP on its GitHub releases, then start this tap's update for `trainstack-ride` or `trainstack-ride@alpha`. To run it by hand:

```sh
gh workflow run update.yml --repo richard-better/homebrew-tap -f cask=trainstack-ride@alpha
```

`scripts/update-trainstack-ride.sh stable|alpha` picks the newest published release of the channel, checks the ZIP against its `SHA256SUMS`, and writes the cask. It never moves a cask to an older version, even if newer releases are deleted. Each cask appears with its channel's first release.

## Menagerie

Install [Menagerie](https://github.com/richard-better/menagerie), the menu bar manager for a fleet of Nix machines, with:

```sh
brew install --cask richard-better/tap/menagerie
```

Menagerie's [release workflow](https://github.com/richard-better/menagerie/actions/workflows/release.yml) publishes each version as a notarized Developer ID ZIP with its `SHA256SUMS` on the GitHub release `v<version>`, then starts this tap's update for `menagerie`; the daily update also checks for new releases. `scripts/update-menagerie.sh` picks the newest published release, checks the ZIP against `SHA256SUMS`, and writes the cask. It never moves the cask to an older version. The cask appears with the first release. The app has no updater, so update it with `brew upgrade --cask menagerie`. To run the update by hand:

```sh
gh workflow run update.yml --repo richard-better/homebrew-tap -f cask=menagerie
```

## Herdr

Install [Herdr](https://herdr.dev/), the native app for coding agents, and [herdr-core](https://github.com/herdrdev/herdr-core), the runtime that keeps its terminals running, with:

```sh
brew install --cask richard-better/tap/herdr
brew install richard-better/tap/herdr-core
```

Herdr ships neither as a Homebrew package. The cask and formula install the same signed builds as Herdr's install scripts, from the release manifests at `https://releases.herdr.dev/app/latest.json` and `https://releases.herdr.dev/core/latest.json`. The app updates itself. It leaves a herdr-core installed by Homebrew to Homebrew, so update it with `brew upgrade herdr-core`, then run `hc server restart` to move the running core to the new version. Terminals keep running.

The update workflow runs daily for both. `scripts/update-herdr.sh` and `scripts/update-herdr-core.sh` check each download against its manifest's checksum and never move to an older version. To run one by hand:

```sh
gh workflow run update.yml --repo richard-better/homebrew-tap -f cask=herdr-core
```

All updates share one concurrency group and rebase before pushing, so they never overwrite each other.
