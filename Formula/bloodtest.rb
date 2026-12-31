class Bloodtest < Formula
  desc "Zero-network, zero-subprocess, read-only-by-default security audit CLI for your local AI dev stack"
  homepage "https://github.com/Vaestro/bloodtest"
  version "0.2.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Vaestro/bloodtest/releases/download/v0.2.2/bloodtest-v0.2.2-darwin-arm64.tar.gz"
      sha256 "ff8ae40dc96e6fb11e61000964c5b030b4697f791d5acbd51d8e693ab301e281"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Vaestro/bloodtest/releases/download/v0.2.2/bloodtest-v0.2.2-linux-x64.tar.gz"
      sha256 "566e623a477fbd55d5fdfad38998a2fa5656ef458b6a09054ce256236a0a64f6"
    end
  end

  def install
    bin.install "bloodtest"
  end

  test do
    assert_match "bloodtest 0.2.2", shell_output("#{bin}/bloodtest --version")
  end
end
