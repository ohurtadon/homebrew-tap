# Homebrew tap for Portinel

[Portinel](https://github.com/ohurtadon/portinel) is a macOS menu bar app built in Rust that shows which dev servers listen on your ports, grouped by project. This repository is its [Homebrew](https://brew.sh) tap.

## Install

```bash
brew install --cask ohurtadon/tap/portinel
```

This installs `Portinel.app` into `/Applications` and links its command line tool, `portinel`, into Homebrew's `bin` directory.

The first time, Homebrew 7 asks you to trust the cask: it prints `Do you want to proceed with the trust change? [y/n]`. Answer `y`. Without a terminal to ask on, such as in a script, it refuses with `Refusing to load cask ... from untrusted tap`; run `brew trust ohurtadon/tap` first. Read the cask before you answer if you want to: it is `Casks/portinel.rb` in this repository.

## Uninstall

```bash
brew uninstall --cask ohurtadon/tap/portinel
```

This quits the app and removes the command line link. Your trusted manifests and favorites stay in `~/Library/Application Support/Portinel`; add `--zap` to remove them as well.

## About this repository

- `Casks/portinel.rb` is generated for each release from the template in the [Portinel repository](https://github.com/ohurtadon/portinel/tree/main/packaging/homebrew) and checked with `brew style` and `brew audit` before it is merged.
- The app is signed with a Developer ID certificate and notarized by Apple. The cask installs the DMG that the release publishes, and Homebrew verifies its SHA-256 checksum.
- Problems with the app or the cask belong in the [Portinel issue tracker](https://github.com/ohurtadon/portinel/issues).

Portinel is dual-licensed under MIT or Apache-2.0.
