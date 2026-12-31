class Bloodtest < Formula
  desc "Zero-network, zero-subprocess, read-only-by-default security audit CLI for your local AI dev stack"
  homepage "https://github.com/Vaestro/bloodtest"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Vaestro/bloodtest/releases/download/v0.2.1/bloodtest-v0.2.1-darwin-arm64.tar.gz"
      sha256 "ab80814e812c5dac3b5e4c7a72a2d036389fb42fc208bce28d9e61ec5530bfbb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Vaestro/bloodtest/releases/download/v0.2.1/bloodtest-v0.2.1-linux-x64.tar.gz"
      sha256 "ed1aef36399fc77227db49fe7493d5a9609e4d1abd26f70cf8180e0275c85c53"
    end
  end

  def install
    bin.install "bloodtest"
  end

  test do
    assert_match "bloodtest 0.2.1", shell_output("#{bin}/bloodtest --version")
  end
end
