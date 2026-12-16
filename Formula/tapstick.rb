class Tapstick < Formula
  desc "Menu bar app that swaps the cursor for a comic pointer that taps on every click"
  homepage "https://github.com/veridynn/tapstick"
  url "https://github.com/veridynn/tapstick/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "27f708a7d5ad6753821e61e59ff75fd89a8b0c781834a5e0778833564066a144"
  head "https://github.com/veridynn/tapstick.git", branch: "main"

  depends_on macos: :sequoia

  def install
    # Built on the user's Mac, so there is no download quarantine and no notarization is needed.
    system "./scripts/build.sh", "--disable-sandbox"
    prefix.install "build/Tapstick.app"
  end

  def caveats
    <<~EOS
      To put Tapstick in your Applications folder:
        ln -sf #{opt_prefix}/Tapstick.app /Applications/Tapstick.app
      Then open it from there or with:
        open #{opt_prefix}/Tapstick.app
    EOS
  end

  test do
    assert_path_exists prefix/"Tapstick.app/Contents/MacOS/Tapstick"
  end
end
