# Homebrew tap for Portero

[Portero](https://github.com/ohurtadon/portero) is a macOS menu bar app that shows which dev servers listen on your ports, grouped by project. This repository is its [Homebrew](https://brew.sh) tap.

> The tap is new: it holds no cask until the first Portero release is published.

## Install

```bash
brew install --cask ohurtadon/tap/portero
```

This installs `Portero.app` into `/Applications` and links its command line tool, `portero`, into Homebrew's `bin` directory.

Homebrew 7 can ask you to trust taps that are not official. If the install stops with a message about trust, run `brew trust --tap ohurtadon/tap` and install again. Read the cask first if you want to: it is `Casks/portero.rb` in this repository.

## Uninstall

```bash
brew uninstall --cask ohurtadon/tap/portero
```

This quits the app and removes the command line link. Your trusted manifests and favorites stay in `~/Library/Application Support/Portero`; add `--zap` to remove them as well.

## About this repository

- `Casks/portero.rb` is generated for each release from the template in the [Portero repository](https://github.com/ohurtadon/portero/tree/main/packaging/homebrew) and checked with `brew style` and `brew audit` before it is merged.
- The app is signed with a Developer ID certificate and notarized by Apple. The cask installs the DMG that the release publishes, and Homebrew verifies its SHA-256 checksum.
- Problems with the app or the cask belong in the [Portero issue tracker](https://github.com/ohurtadon/portero/issues).

Portero is dual-licensed under MIT or Apache-2.0.
