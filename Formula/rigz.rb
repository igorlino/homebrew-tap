class Rigz < Formula
  desc "Sets up and maintains a developer machine on macOS and WSL2"
  homepage "https://github.com/igorlino/rigz"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/igorlino/rigz/releases/download/v0.1.2/rigz-0.1.2-darwin-arm64.tar.gz"
      sha256 "5c27e811151a22f9cab7597f023a4dd7d51d81a676c4942f009314b8e3bae909"
    end
    on_intel do
      url "https://github.com/igorlino/rigz/releases/download/v0.1.2/rigz-0.1.2-darwin-amd64.tar.gz"
      sha256 "0888e782e1f971912c7bbb5b83ee8ac41da54a99513ee3efa8221b258a72c007"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/igorlino/rigz/releases/download/v0.1.2/rigz-0.1.2-linux-arm64.tar.gz"
      sha256 "107042fdb35695e0baf824bb4c64f84176270deae78526fc85c2fc4dfe5e3452"
    end
    on_intel do
      url "https://github.com/igorlino/rigz/releases/download/v0.1.2/rigz-0.1.2-linux-amd64.tar.gz"
      sha256 "b2f4a46082fa973829d4e10247a9bd30b5f9905e24a4095e81a11f70ef21b487"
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
