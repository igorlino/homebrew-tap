class Rigz < Formula
  desc "Sets up and maintains a developer machine on macOS and WSL2"
  homepage "https://github.com/igorlino/rigz"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/igorlino/rigz/releases/download/v0.2.0/rigz-0.2.0-darwin-arm64.tar.gz"
      sha256 "8927af98c31c4e0bb7a826bb0fb64b0b1c9160b09ebedc8cae498d23a565a707"
    end
    on_intel do
      url "https://github.com/igorlino/rigz/releases/download/v0.2.0/rigz-0.2.0-darwin-amd64.tar.gz"
      sha256 "a172bc2a5b4e88af2617b308ef3f01de04504b248efff6e7ed5ea9047c93f072"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/igorlino/rigz/releases/download/v0.2.0/rigz-0.2.0-linux-arm64.tar.gz"
      sha256 "2dca70d9de5d0998da69ddfad470042271dab5140ad728e06e32a93515f353a0"
    end
    on_intel do
      url "https://github.com/igorlino/rigz/releases/download/v0.2.0/rigz-0.2.0-linux-amd64.tar.gz"
      sha256 "b8bbaf22f53613c21e116c798629465b71a5fb7ec1948d49bf4b501f8aba8c27"
    end
  end

  depends_on "bash"
  depends_on "igorlino/tap/justz"
  depends_on "jq"
  depends_on "just"

  def install
    bin.install "rigz"
  end

  def caveats
    <<~EOS
      Set up this machine:
        rigz setup -n    # what it would do
        rigz setup
      A machine of the old tool (tz):
        rigz migrate -n
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rigz --version")
  end
end
