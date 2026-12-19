class Gik < Formula
  desc "Open a git repository in your git client: GitKraken, SourceGit or lazygit"
  homepage "https://github.com/igorlino/gik"
  license "MIT"

  depends_on "fzf"
  depends_on "zoxide"

  on_macos do
    on_arm do
      url "https://github.com/igorlino/gik/releases/download/v0.1.3/gik-0.1.3-darwin-arm64.tar.gz"
      sha256 "5937c92429d42984783e311f91be366320197aa5471620fd6e10068bc4bec132"
    end
    on_intel do
      url "https://github.com/igorlino/gik/releases/download/v0.1.3/gik-0.1.3-darwin-amd64.tar.gz"
      sha256 "8a8684c755eca0ab64262b6ae9c629fbb70982c07c2da9aeea3ead72a324e2ec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/igorlino/gik/releases/download/v0.1.3/gik-0.1.3-linux-arm64.tar.gz"
      sha256 "35fe793144b53cd16637fc8bbca670ae34516d33f74ef9d1c994cabf409acd97"
    end
    on_intel do
      url "https://github.com/igorlino/gik/releases/download/v0.1.3/gik-0.1.3-linux-amd64.tar.gz"
      sha256 "071fb2895eaa8560e257f773606cc08d709766e04a6dc5137fdef189a0184501"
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
