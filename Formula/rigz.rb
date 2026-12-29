class Rigz < Formula
  desc "Sets up and maintains a developer machine on macOS and WSL2"
  homepage "https://github.com/igorlino/rigz"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/igorlino/rigz/releases/download/v0.1.1/rigz-0.1.1-darwin-arm64.tar.gz"
      sha256 "0ad13a6abaaabb907bfd34b20a27def76c165fe02243da489fbf72d819dbfa60"
    end
    on_intel do
      url "https://github.com/igorlino/rigz/releases/download/v0.1.1/rigz-0.1.1-darwin-amd64.tar.gz"
      sha256 "54310976445636f76ee675cfb946e285bc4b91a9d9c8d1794cb06114efb3b34a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/igorlino/rigz/releases/download/v0.1.1/rigz-0.1.1-linux-arm64.tar.gz"
      sha256 "b0a1cb819afc903649402f186b283c88d78771c560f48c404c5b2aaecbc69281"
    end
    on_intel do
      url "https://github.com/igorlino/rigz/releases/download/v0.1.1/rigz-0.1.1-linux-amd64.tar.gz"
      sha256 "9163ce15d175525cf67082fa8cef14a2310023ed1653a9b941884e459cb7899a"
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
