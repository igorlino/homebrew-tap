class Justz < Formula
  desc "Help, checks and shims for just"
  homepage "https://github.com/igorlino/justz"
  version "0.15.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/igorlino/justz/releases/download/v0.15.0/justz-0.15.0-darwin-arm64.tar.gz"
      sha256 "092fe51f63a33ff6055c1dda8b8d5ab5eaed4980184d8cf5b2b9949944ec5a7b"
    end
    on_intel do
      url "https://github.com/igorlino/justz/releases/download/v0.15.0/justz-0.15.0-darwin-amd64.tar.gz"
      sha256 "ab09aee19153583d93288471c9d60b4fe9950c5a38bde427484461fdb1a1e2ea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/igorlino/justz/releases/download/v0.15.0/justz-0.15.0-linux-arm64.tar.gz"
      sha256 "a05c6f3113f0e223adb76fefbcc7d795461ce0201ec6917d2d72f2ed00ced6cd"
    end
    on_intel do
      url "https://github.com/igorlino/justz/releases/download/v0.15.0/justz-0.15.0-linux-amd64.tar.gz"
      sha256 "5e504ae6de7b1c88a6fd66f00ac927862c4644c64a2962c1b04857bf4ec4ae68"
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
