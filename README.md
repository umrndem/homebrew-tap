# XM6 Bar for Homebrew

Install [XM6 Bar](https://github.com/umrndem/XM6Bar) on a Mac running macOS 13 or later. This is a third-party tap maintained alongside the app.

```sh
brew install --cask umrndem/tap/xm6bar
```

Run the command as the signed-in user. It uses the same per-user installer as the [GitHub release](https://github.com/umrndem/XM6Bar/releases/latest). The cask checks the ZIP against its pinned SHA-256 digest. The installer fetches and verifies six product photos from Sony, builds the icon and starts XM6 Bar at login. The app is ad hoc signed and has no Apple notarization. macOS may ask for approval.

If a previous copy was installed directly, this replaces it in `~/Applications`. Homebrew will then manage that installation. Pair your WH-1000XM6 in Bluetooth settings and allow access when prompted.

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
