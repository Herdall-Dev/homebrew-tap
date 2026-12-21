# Homebrew Cask for Herdall (published to edipert/homebrew-tap/Casks/herdall.rb).
cask "herdall" do
  version "0.8.0"
  sha256 "ef1026474cec1b5ffb29a0cf5b7e33dc0314f21badf520ad1cd3e66c55c9a20f"

  url "https://github.com/edipert/herdall-releases/releases/download/v#{version}/Herdall-#{version}.dmg"
  name "Herdall"
  desc "Passive mission control & mobile companion for coding agents"
  homepage "https://herdall.dev"

  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "Herdall.app"
  binary "#{appdir}/Herdall.app/Contents/Helpers/herdall"

  uninstall launchctl: "dev.herdall.daemon",
            quit:      "dev.herdall.mac"

  zap trash: [
    "~/.herdall",
    "~/Library/LaunchAgents/dev.herdall.daemon.plist",
    "~/Library/Preferences/dev.herdall.mac.plist",
  ]
end
