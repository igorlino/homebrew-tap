class Gik < Formula
  desc "Open a git repository in GitKraken, SourceGit or lazygit"
  homepage "https://github.com/igorlino/gik"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/igorlino/gik/releases/download/v0.1.0/gik-0.1.0-darwin-arm64.tar.gz"
      sha256 "3577a5bbb71f5bf57ce8a4257e6ccc222341a361cd9305daf4c043369b2f7c3c"
    end
    on_intel do
      url "https://github.com/igorlino/gik/releases/download/v0.1.0/gik-0.1.0-darwin-amd64.tar.gz"
      sha256 "a3ea42f3dff9df5ab8c640f69c958d7f2c224dfd7dc9364c6ac1c7ff83e48ef8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/igorlino/gik/releases/download/v0.1.0/gik-0.1.0-linux-arm64.tar.gz"
      sha256 "7a29f1dc6208c7a601069e79c6541add80e071292d6bd44a0cc8ce2310a334df"
    end
    on_intel do
      url "https://github.com/igorlino/gik/releases/download/v0.1.0/gik-0.1.0-linux-amd64.tar.gz"
      sha256 "857a83e10ddc2f8c60d5c5b9b292f4e5074b779eab4d4763fb079c6002ad66be"
    end
  end

  depends_on "fzf"
  depends_on "zoxide"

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
