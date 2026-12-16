cask "tapstick" do
  version "0.1.0"
  sha256 "db1a115a6c2711a3a70a1a0c1becf308469fd8ffcfa3df19ab4ab1356dea6ebd"

  url "https://github.com/veridynn/tapstick/releases/download/v#{version}/Tapstick-#{version}.zip"
  name "Tapstick"
  desc "Menu bar app that swaps the cursor for a comic pointer that taps on every click"
  homepage "https://github.com/veridynn/tapstick"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Tapstick.app"

  zap trash: "~/Library/Preferences/local.tapstick.app.plist"

  caveats <<~EOS
    Tapstick is not signed by Apple, so macOS blocks the first launch.
    Allow it once in System Settings → Privacy & Security → Open Anyway.
    To skip this, install the formula instead, which builds on your Mac:
      brew install --formula veridynn/tap/tapstick
  EOS
end
