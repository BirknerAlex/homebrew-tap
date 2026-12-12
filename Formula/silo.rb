class Silo < Formula
  desc "Self-hosted package registry for RPM, Alpine APK, and npm"
  homepage "https://github.com/BirknerAlex/silo"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/BirknerAlex/silo/releases/download/v0.19.1/silo-v0.19.1-aarch64-apple-darwin.tar.gz"
      sha256 "505152976d40a1c70ab5da92698ca35a0128c3cd98220885566a98ef937df61c"
    else
      url "https://github.com/BirknerAlex/silo/releases/download/v0.19.1/silo-v0.19.1-x86_64-apple-darwin.tar.gz"
      sha256 "9233096c9b6e60d5aadd1f740bc9a214bcd00b3eff1610c6569e483671ed4ade"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/BirknerAlex/silo/releases/download/v0.19.1/silo-v0.19.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6b73d9113ab7f4278f45e8c5ce5df0fb875db110f1436f9847b9e90c8cb7325c"
    else
      url "https://github.com/BirknerAlex/silo/releases/download/v0.19.1/silo-v0.19.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "45bac680d9e1e11923639ec4422634657531afa5670f1578c67daa79ff6a2312"
    end
  end

  def install
    bin.install "silo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/silo --version")
  end
end
