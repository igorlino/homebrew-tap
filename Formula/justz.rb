class Justz < Formula
  desc "Help, checks and shims for just"
  homepage "https://github.com/igorlino/justz"
  version "0.14.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/igorlino/justz/releases/download/v0.14.1/justz-0.14.1-darwin-arm64.tar.gz"
      sha256 "9fad0e33ae7c37977993d38f9612da0dd94089c3a08681514a4051b08af7b63d"
    end
    on_intel do
      url "https://github.com/igorlino/justz/releases/download/v0.14.1/justz-0.14.1-darwin-amd64.tar.gz"
      sha256 "ec7698533d5575b0bf721f1f018e0940906d15cb0b859483850c333168bc75c6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/igorlino/justz/releases/download/v0.14.1/justz-0.14.1-linux-arm64.tar.gz"
      sha256 "aea6076790026022f8bea8663f932da2c3c8619a9ba1e3910eb183d2e0558d4e"
    end
    on_intel do
      url "https://github.com/igorlino/justz/releases/download/v0.14.1/justz-0.14.1-linux-amd64.tar.gz"
      sha256 "aa53d077d8813efe614ed248527057436efbe19696ccac50b505c97325685658"
    end
  end

  depends_on "just"

  def install
    bin.install "justz"
    # justz acts as jz and jzh when started under those names
    bin.install_symlink "justz" => "jz"
    bin.install_symlink "justz" => "jzh"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/justz --version")
  end
end
