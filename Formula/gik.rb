class Gik < Formula
  desc "Open a git repository in GitKraken, SourceGit or lazygit"
  homepage "https://github.com/igorlino/gik"
  license "MIT"

  depends_on "fzf"
  depends_on "zoxide"

  on_macos do
    on_arm do
      url "https://github.com/igorlino/gik/releases/download/v0.1.2/gik-0.1.2-darwin-arm64.tar.gz"
      sha256 "e87449a249cec510b3f4af6013cd6cf8100753922b72bb95a43f3bf47a95222f"
    end
    on_intel do
      url "https://github.com/igorlino/gik/releases/download/v0.1.2/gik-0.1.2-darwin-amd64.tar.gz"
      sha256 "458390c7b2f5406484beabc00063204a324730499d380ee0792c531f686d5811"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/igorlino/gik/releases/download/v0.1.2/gik-0.1.2-linux-arm64.tar.gz"
      sha256 "3b9e464e308b183cc6f2078a272fa576d516d10fd255e3a934e0aa6c38fc1445"
    end
    on_intel do
      url "https://github.com/igorlino/gik/releases/download/v0.1.2/gik-0.1.2-linux-amd64.tar.gz"
      sha256 "4466a1341181d32c607d1c46e1dbb87d01c66ee2dd5dd61bebf7389d7ef475dd"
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
