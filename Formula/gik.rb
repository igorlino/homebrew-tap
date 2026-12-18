class Gik < Formula
  desc "Open a git repository in GitKraken, SourceGit or lazygit"
  homepage "https://github.com/igorlino/gik"
  license "MIT"

  depends_on "fzf"
  depends_on "zoxide"

  on_macos do
    on_arm do
      url "https://github.com/igorlino/gik/releases/download/v0.1.1/gik-0.1.1-darwin-arm64.tar.gz"
      sha256 "b20f8e445dfa3d031335351a5f1aac4e37845adf145204880c93a236c436fa2c"
    end
    on_intel do
      url "https://github.com/igorlino/gik/releases/download/v0.1.1/gik-0.1.1-darwin-amd64.tar.gz"
      sha256 "36e653d8dfb7aa784068fc64b093c9a7e8b6308ca01276e366a85058868745c2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/igorlino/gik/releases/download/v0.1.1/gik-0.1.1-linux-arm64.tar.gz"
      sha256 "16b6e63d7e62aaf0c0d460f7b2c3d890bb528b4e5a123c777ddf275d45072915"
    end
    on_intel do
      url "https://github.com/igorlino/gik/releases/download/v0.1.1/gik-0.1.1-linux-amd64.tar.gz"
      sha256 "2f547a5ea267d141ad5dec23224116d4b3e2c06b82faf8a7c8a1c05dc4cc1531"
    end
  end

  def install
    bin.install "gik"
    # gik acts as gik -i when started as giki
    bin.install_symlink "gik" => "giki"
    zsh_completion.install "completions/_gik"
    bash_completion.install "completions/gik.bash" => "gik"
  end

  def caveats
    <<~TEXT
      gik needs a git client. Install one, then run gik -C to check:
        brew install lazygit
        brew install --cask gitkraken   (macOS)
        brew install --cask sourcegit   (macOS)
    TEXT
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gik --version")
    system "git", "init", "-q", testpath/"repo"
    assert_equal (testpath/"repo").realpath.to_s, shell_output("#{bin}/gik -n #{testpath}/repo").strip
  end
end
