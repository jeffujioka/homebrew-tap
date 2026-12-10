class Senna < Formula
  desc "Encode images as 24-bit colour ANSI art and show them as a shell-startup banner"
  homepage "https://github.com/jeffujioka/senna"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jeffujioka/senna/releases/download/v0.1.1/senna-v0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "471850bfd76d3b4af447cc4b2e0edd8468cdfae54c3ea1eb43d0168b97a099c1"
    end
    on_intel do
      url "https://github.com/jeffujioka/senna/releases/download/v0.1.1/senna-v0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "3e07872979acdf6d2bb765a76e13986b420446264c3c93a07b778a3d18dac876"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jeffujioka/senna/releases/download/v0.1.1/senna-v0.1.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3579c5f000950702679a1f1f4794ad72838aca7d813f8edf04fe2861a8ea344b"
    end
    on_intel do
      url "https://github.com/jeffujioka/senna/releases/download/v0.1.1/senna-v0.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8a9ebd8806ed19b6796f97b7f117407b72aacd0613d5abaa30d58e522fb1947d"
    end
  end

  def install
    bin.install "senna"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/senna --version")
  end
end
