# crnc3vic/homebrew-tap

Homebrew casks for [Editorio](https://github.com/crnc3vic/editorio) and the other free Mac apps from [crncevic.org](https://editorio.crncevic.org).

## Install

```sh
brew trust --cask crnc3vic/tap/editorio
brew install --cask crnc3vic/tap/editorio
```

Homebrew 7 asks you to trust a tap that is not official, so the first line comes once. After that the short name works:

```sh
brew upgrade --cask editorio
brew info --cask editorio
```

## Uninstall

```sh
brew uninstall --cask editorio          # remove the app
brew uninstall --zap --cask editorio    # remove the app and its settings
```

## Casks

| Cask | App | Source |
|---|---|---|
| `editorio` | Editorio — Markdown reader and code editor for macOS | [crnc3vic/editorio](https://github.com/crnc3vic/editorio) |

Every cask here installs a build that is signed with an Apple Developer ID and notarized by Apple.
