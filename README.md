# Homebrew tap for OpenRig

[OpenRig](https://github.com/naveenkash/openrig) is a free, open-source guitar and bass amp and effects rig.

```sh
brew tap naveenkash/openrig
brew trust naveenkash/openrig   # Homebrew 7 and later ask for this before using a tap
brew install --cask openrig
```

This installs the standalone app and the VST3, AU and CLAP plug-ins from the latest macOS release. It asks for your password, because the plug-ins go in `/Library/Audio/Plug-Ins`.

```sh
brew upgrade --cask openrig     # update
brew uninstall --cask openrig   # remove; presets in ~/Documents/OpenRig are kept
```

## After a release

Set `version` in `Casks/openrig.rb` to the new version and `sha256` to the hash of its `.pkg` (`shasum -a 256 OpenRig-<version>-macOS.pkg`), then run `brew audit --cask --strict --online naveenkash/openrig/openrig`.
