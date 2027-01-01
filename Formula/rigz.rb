class Rigz < Formula
  desc "Sets up and maintains a developer machine on macOS and WSL2"
  homepage "https://github.com/igorlino/rigz"
  version "0.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/igorlino/rigz/releases/download/v0.3.1/rigz-0.3.1-darwin-arm64.tar.gz"
      sha256 "911c25a80ec92308a7a158c6dd1609283b54644a97a754eb140949870766f25c"
    end
    on_intel do
      url "https://github.com/igorlino/rigz/releases/download/v0.3.1/rigz-0.3.1-darwin-amd64.tar.gz"
      sha256 "b611196ef3bf29ae9213db1cf75875da10536ebf674542b0aad9c1fd915d273d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/igorlino/rigz/releases/download/v0.3.1/rigz-0.3.1-linux-arm64.tar.gz"
      sha256 "a6f7ae6d2070c78016850587901ee2bf8354020095e66ad0d5c738a46c50476e"
    end
    on_intel do
      url "https://github.com/igorlino/rigz/releases/download/v0.3.1/rigz-0.3.1-linux-amd64.tar.gz"
      sha256 "a47c9e28b86592fde6fdc9793142997a2049d360e1a316c150eec9a459fe5ba5"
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
