# Homebrew tap

## OpenRig

[OpenRig](https://github.com/naveenkash/openrig) is a free, open-source guitar and bass amp and effects rig.

```sh
brew tap naveenkash/tap
brew trust naveenkash/tap   # Homebrew 7 and later ask for this before using a tap
brew install --cask openrig
```

This installs the standalone app and the VST3, AU and CLAP plug-ins from the latest macOS release. It asks for your password, because the plug-ins go in `/Library/Audio/Plug-Ins`.

```sh
brew upgrade --cask openrig     # update
brew uninstall --cask openrig   # remove; presets in ~/Documents/OpenRig are kept
```

After a release, `scripts/update-cask.sh` in the OpenRig repository sets the cask's version and hash.
