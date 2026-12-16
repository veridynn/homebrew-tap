cask "tapstick" do
  version "0.1.1"
  sha256 "90b644f4a8ad224528a8ce1393cc0930011434967b585749d95ffdc2159f6f82"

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
