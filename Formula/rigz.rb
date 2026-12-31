class Rigz < Formula
  desc "Sets up and maintains a developer machine on macOS and WSL2"
  homepage "https://github.com/igorlino/rigz"
  version "0.1.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/igorlino/rigz/releases/download/v0.1.4/rigz-0.1.4-darwin-arm64.tar.gz"
      sha256 "98b6569711efd8624b9a6c60475308ac50245b2dc8b142a9f48df55d3422c2fb"
    end
    on_intel do
      url "https://github.com/igorlino/rigz/releases/download/v0.1.4/rigz-0.1.4-darwin-amd64.tar.gz"
      sha256 "b06f85e24561210b47ca3f51fdc7f8d5b702af8780fd0f994885baf3696b95fa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/igorlino/rigz/releases/download/v0.1.4/rigz-0.1.4-linux-arm64.tar.gz"
      sha256 "e20bfe35cf0aaf2c82d0bef392b3e27f458ecedd2d17be1813f7854df01711aa"
    end
    on_intel do
      url "https://github.com/igorlino/rigz/releases/download/v0.1.4/rigz-0.1.4-linux-amd64.tar.gz"
      sha256 "59ed8f11aaf7f7415818373b447e8c459600c124318a33f150a2f74bcc2d9641"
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
