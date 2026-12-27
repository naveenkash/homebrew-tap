# Homebrew tap for OpenRig

[OpenRig](https://github.com/naveenkash/openrig) is a free, open-source guitar and bass amp and effects rig.

```sh
brew install --cask naveenkash/openrig/openrig
```

This installs the standalone app and the VST3, AU and CLAP plug-ins from the latest macOS release. It asks for your password, because the plug-ins go in `/Library/Audio/Plug-Ins`.

```sh
brew upgrade --cask openrig     # update
brew uninstall --cask openrig   # remove; presets in ~/Documents/OpenRig are kept
```
