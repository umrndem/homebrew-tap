cask "xm6bar" do
  version "2.3"
  sha256 "a2fea9293510da6e8e797c3370f6695e4622b0e9fd4b646fac941da37dc9a8e1"

  url "https://github.com/umrndem/XM6Bar/releases/download/v#{version}/XM6Bar.zip"
  name "XM6 Bar"
  desc "Menu bar controls and wear detection for Sony WH-1000XM6 headphones"
  homepage "https://github.com/umrndem/XM6Bar"

  depends_on macos: ">= :ventura"

  # The release installer verifies the photos, assembles the app and registers
  # its login service for the current user. Both scripts run without sudo.
  installer script: {
    executable: "XM6Bar/install.sh",
    sudo:       false,
  }

  uninstall script: {
    executable: "XM6Bar/uninstall.sh",
    sudo:       false,
  }

  caveats <<~EOS
    XM6 Bar lives in ~/Applications and starts at login. Connect your
    WH-1000XM6 and allow Bluetooth access if prompted. The menu bar item
    is hidden while the headphones are disconnected.
    The Terminal viewer is at ~/.local/bin/xm6.
  EOS
end
