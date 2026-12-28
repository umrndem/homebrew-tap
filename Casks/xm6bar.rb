cask "xm6bar" do
  version "2.7"
  sha256 "d2ee38b6d77eb4695d6bc5e6b4789054d2ce20400801adf761190b3108a87ddb"

  source = "e4721e529105c3900e3f75de38dbc182569ccdcd"
  url "https://github.com/umrndem/XM6Bar/archive/#{source}.tar.gz"
  name "XM6 Bar"
  desc "Menu bar controls and wear detection for Sony WH-1000XM6 headphones"
  homepage "https://github.com/umrndem/XM6Bar"

  depends_on macos: :ventura

  # Build locally with Apple's Command Line Tools. The release binaries
  # are ad hoc signed. The installer registers a per-user login service.
  installer script: {
    executable: "/usr/bin/make",
    args:       ["-C", "#{staged_path}/XM6Bar-#{source}", "install-user"],
    sudo:       false,
  }

  uninstall script: {
    executable: "XM6Bar-#{source}/uninstall.sh",
    sudo:       false,
  }

  caveats <<~EOS
    XM6 Bar lives in ~/Applications and starts at login. Connect your
    WH-1000XM6 and allow Bluetooth access if prompted. The menu bar item
    is hidden while the headphones are disconnected. Renamed pairs are
    detected by Bluetooth product ID. Reopen the app for connection help.
    The Terminal viewer is at ~/.local/bin/xm6.
  EOS
end
