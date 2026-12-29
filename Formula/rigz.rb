class Rigz < Formula
  desc "Sets up and maintains a developer machine on macOS and WSL2"
  homepage "https://github.com/igorlino/rigz"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/igorlino/rigz/releases/download/v0.1.0/rigz-0.1.0-darwin-arm64.tar.gz"
      sha256 "8761219199e934ad9788188b2eb5b3fa66b6293b0ed4dd1174fd7867eada8cdf"
    end
    on_intel do
      url "https://github.com/igorlino/rigz/releases/download/v0.1.0/rigz-0.1.0-darwin-amd64.tar.gz"
      sha256 "2c9a282d4759537b7b9bf4d480eafbe7c277ccc221399e959e3b673f9a9ca7a2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/igorlino/rigz/releases/download/v0.1.0/rigz-0.1.0-linux-arm64.tar.gz"
      sha256 "50a040f216d08876ea00cbbd1be47c74354f88f95273c8d5c14e8cab43c509e7"
    end
    on_intel do
      url "https://github.com/igorlino/rigz/releases/download/v0.1.0/rigz-0.1.0-linux-amd64.tar.gz"
      sha256 "972f6e927cfbaa3c07c7176973d5140b4327f2ff79b746603afad4b3254286e9"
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
