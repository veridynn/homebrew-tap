class Tapstick < Formula
  desc "Menu bar app that swaps the cursor for a comic pointer that taps on every click"
  homepage "https://github.com/veridynn/tapstick"
  url "https://github.com/veridynn/tapstick/archive/refs/tags/v0.1.2.tar.gz"
  sha256 "d631387e1c2a786b958621166bc97ba3fdbe18128d5268432ec4c853f6c5fa15"
  license "MIT"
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
