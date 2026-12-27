cask "xm6bar" do
  version "2.3"
  sha256 "b542211b802898f23c211e55e1c28c7a0f13c32372329c563b7f1b2c75f04757"

  source = "fed182ed479b65329d44d3809123cb7d84de0f9c"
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
    is hidden while the headphones are disconnected.
    The Terminal viewer is at ~/.local/bin/xm6.
  EOS
end
