class Senna < Formula
  desc "Encode images as 24-bit colour ANSI art and show them as a shell-startup banner"
  homepage "https://github.com/jeffujioka/senna"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jeffujioka/senna/releases/download/v0.1.0/senna-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "820d07555d69bbac3b90d0f021c20f2439df9749e1061cf9ae23425de9a27459"
    end
    on_intel do
      url "https://github.com/jeffujioka/senna/releases/download/v0.1.0/senna-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "3b229f180f87bc8019aa06ecd37ed6b14b0dc6f729ef70a3823c1d2644f4f087"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jeffujioka/senna/releases/download/v0.1.0/senna-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e1459aebdb87495d03dc0148011739abc6df52497561870127b3d928f1f03443"
    end
    on_intel do
      url "https://github.com/jeffujioka/senna/releases/download/v0.1.0/senna-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7f4690d8d7dbbce3546873fef3c4c7e774fae55cdc311d3f08d4a7e00e5cdece"
    end
  end

  def install
    bin.install "senna"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/senna --version")
  end
end
