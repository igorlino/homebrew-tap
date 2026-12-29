class Justz < Formula
  desc "Help, checks and shims for just"
  homepage "https://github.com/igorlino/justz"
  version "0.14.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/igorlino/justz/releases/download/v0.14.0/justz-0.14.0-darwin-arm64.tar.gz"
      sha256 "1612a95dd8752dd6e933d1da81e82ac0d814069717f356b935edf6de09eee517"
    end
    on_intel do
      url "https://github.com/igorlino/justz/releases/download/v0.14.0/justz-0.14.0-darwin-amd64.tar.gz"
      sha256 "b19767eea2dfe544cca08bdcf017cfe537978eb2902ee8ecd2b97cb48f012e93"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/igorlino/justz/releases/download/v0.14.0/justz-0.14.0-linux-arm64.tar.gz"
      sha256 "a0f9fd2eedf9a54c8408550b510f7f74e709ae86d012fe95a1210d095076842e"
    end
    on_intel do
      url "https://github.com/igorlino/justz/releases/download/v0.14.0/justz-0.14.0-linux-amd64.tar.gz"
      sha256 "3e22d2f0120c9b27f746f409ba790f22a177805847cc4f4aad144cc3cd5913b8"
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
