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
      url "https://github.com/BirknerAlex/silo/releases/download/v0.19.0/silo-v0.19.0-aarch64-apple-darwin.tar.gz"
      sha256 "7ee53749b6e81c71263d425742eba8b6647943547718339b644006b7a2eace6e"
    else
      url "https://github.com/BirknerAlex/silo/releases/download/v0.19.0/silo-v0.19.0-x86_64-apple-darwin.tar.gz"
      sha256 "c9e9110447292934513a191fb3eda4a0e66a2d5448c1a7ebf8866509e56ddeab"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/BirknerAlex/silo/releases/download/v0.19.0/silo-v0.19.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0fda773b687ed51c269f74410c6e2e862af29f22553477e3a40ea139ed8dc2b4"
    else
      url "https://github.com/BirknerAlex/silo/releases/download/v0.19.0/silo-v0.19.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d09df3e9c3ae7f46e1fdf076f29bca621190e08a0f233b22a5a54129b55891a2"
    end
  end

  def install
    bin.install "silo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/silo --version")
  end
end
