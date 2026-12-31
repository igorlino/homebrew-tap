class Justz < Formula
  desc "Help, checks and shims for just"
  homepage "https://github.com/igorlino/justz"
  version "0.14.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/igorlino/justz/releases/download/v0.14.2/justz-0.14.2-darwin-arm64.tar.gz"
      sha256 "b0a16755beb55a1bea57abd713f0bc964036bc2ea2d44d2763d17339994e7b04"
    end
    on_intel do
      url "https://github.com/igorlino/justz/releases/download/v0.14.2/justz-0.14.2-darwin-amd64.tar.gz"
      sha256 "da8f2d826878e4df72489a2b6f61d42982d7d1b902e85066fb4ad392568afc86"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/igorlino/justz/releases/download/v0.14.2/justz-0.14.2-linux-arm64.tar.gz"
      sha256 "567bcb0dfd821e666e0ce7c3d647d56f03d931dfe5646920e489be1beb49a634"
    end
    on_intel do
      url "https://github.com/igorlino/justz/releases/download/v0.14.2/justz-0.14.2-linux-amd64.tar.gz"
      sha256 "5cf5757ea26cdcf6652df283c5f3bb378321c775f083f90d60148586ad05d19f"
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
