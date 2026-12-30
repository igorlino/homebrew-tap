class Rigz < Formula
  desc "Sets up and maintains a developer machine on macOS and WSL2"
  homepage "https://github.com/igorlino/rigz"
  version "0.1.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/igorlino/rigz/releases/download/v0.1.3/rigz-0.1.3-darwin-arm64.tar.gz"
      sha256 "e7af8a79afadcb5cbb6359c85fd5619cb5666692bff63ccf204e0e00bbd91fae"
    end
    on_intel do
      url "https://github.com/igorlino/rigz/releases/download/v0.1.3/rigz-0.1.3-darwin-amd64.tar.gz"
      sha256 "1276aae92b995ae2cdfe6b14221d5562dd07b68c1244458382755d0e6932f7e2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/igorlino/rigz/releases/download/v0.1.3/rigz-0.1.3-linux-arm64.tar.gz"
      sha256 "961117853c3c3ebbe97237f718344e8dbacf314fb5bfce7e8b065eea3c4bad9d"
    end
    on_intel do
      url "https://github.com/igorlino/rigz/releases/download/v0.1.3/rigz-0.1.3-linux-amd64.tar.gz"
      sha256 "519fa5447329d9c199803e5539a855050a04e68b62b112f8a6a59c06d84ce16b"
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
