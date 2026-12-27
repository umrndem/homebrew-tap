# XM6 Bar for Homebrew

Install [XM6 Bar](https://github.com/umrndem/XM6Bar) on a Mac running macOS 13 or later. This is a third-party tap maintained alongside the app. You need Apple’s Command Line Tools or Xcode. If needed, run `xcode-select --install` first and wait for it to finish.

```sh
brew install --cask umrndem/tap/xm6bar
```

Run this from your signed-in macOS session without sudo. Homebrew verifies a pinned source archive, then builds XM6 Bar locally. The first build may take a few minutes. The installer sets up a login service and retrieves verified Sony photos when available. Missing photos never block installation. It uses ad hoc signing. The app has no Apple notarization.

If a previous copy was installed directly, this replaces it in `~/Applications`. Homebrew will then manage that installation. Pair your WH-1000XM6 in Bluetooth settings and allow access when prompted. Renamed headphones are detected using their Bluetooth product ID. Reopen XM6 Bar for connection help.

## Update

```sh
brew update && brew upgrade --cask umrndem/tap/xm6bar
```

## Uninstall

```sh
brew uninstall --cask xm6bar
```

This removes the application, its login service and Terminal tools. Your saved EQ profiles remain on your Mac.

[Source, screenshots and help](https://github.com/umrndem/XM6Bar) · [Report an installation issue](https://github.com/umrndem/homebrew-tap/issues)
