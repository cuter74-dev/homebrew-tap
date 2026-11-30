# cuter74-dev/homebrew-tap

Homebrew tap for [wowTerminal](https://github.com/cuter74-dev/wowTerminal) — a terminal with an AI assistant, SSH host manager and dual-pane SFTP.

```sh
brew tap cuter74-dev/tap
brew trust cuter74-dev/tap      # Homebrew 7+ asks you to trust third-party taps once
brew install --cask wowterminal
```

The app is signed with a Developer ID and notarized. It updates itself, so `brew upgrade` is not needed (`auto_updates true`).

## Updating the cask (maintainers)

1. Set `version` to the new release.
2. Put the `sha256` of `wowTerminal_<version>_aarch64.dmg` and `wowTerminal_<version>_x64.dmg` from the GitHub Release (`gh release view v<version> --json assets`).
3. `brew style Casks/wowterminal.rb` and `brew fetch --cask cuter74-dev/tap/wowterminal` (and `--arch=intel`).
