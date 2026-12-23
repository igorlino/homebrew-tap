class Justz < Formula
  desc "Help, checks and shims for just"
  homepage "https://github.com/igorlino/justz"
  version "0.13.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/igorlino/justz/releases/download/v0.13.0/justz-0.13.0-darwin-arm64.tar.gz"
      sha256 "d77ed7a1cac05bcb5eb40895257d274903318c671838cdff31fa9e221731a19d"
    end
    on_intel do
      url "https://github.com/igorlino/justz/releases/download/v0.13.0/justz-0.13.0-darwin-amd64.tar.gz"
      sha256 "90df4b60a1d42d31c8ce2b084c4473af65ae5ae26364481c89168b3569fdbcdb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/igorlino/justz/releases/download/v0.13.0/justz-0.13.0-linux-arm64.tar.gz"
      sha256 "f51b407359fcc220034f093e94dc97f97f7e368fdd701a2ed33d013cc0ee6a8f"
    end
    on_intel do
      url "https://github.com/igorlino/justz/releases/download/v0.13.0/justz-0.13.0-linux-amd64.tar.gz"
      sha256 "0fbd6ea40e65a5c5c830ffae165f94410ba547f2ff9e8ec58dbcfd56d6b153ff"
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
