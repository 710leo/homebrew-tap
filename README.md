# TokenDot Homebrew tap

This tap provides the macOS cask for [TokenDot](https://github.com/710leo/tokendot).

## Install

On macOS 12 or later, run

```sh
brew install --cask 710leo/tap/tokendot
```

TokenDot has a built-in updater, so the cask sets `auto_updates true` to let `brew upgrade` skip the app when it already matches or exceeds the tap version.

## Update the cask

After publishing a new [TokenDot release](https://github.com/710leo/tokendot/releases), run the following from the tap repository with the version number alone (omit the `v` prefix).

```sh
bin/bump 0.1.1
git diff -- Casks/tokendot.rb
```

The script reads the universal DMG checksum from the release's `SHA256SUMS`, updates the version and SHA-256, and runs `brew style` on the cask. Review and commit the changes separately.
