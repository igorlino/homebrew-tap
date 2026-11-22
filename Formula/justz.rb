class Justz < Formula
  desc "Help, checks and shims for just"
  homepage "https://github.com/igorlino/justz"
  version "0.11.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/igorlino/justz/releases/download/v0.11.0/justz-0.11.0-darwin-arm64.tar.gz"
      sha256 "561a4f55aebf7d19f5b83bbd09927d6f23ed8ddc7fa7452e67d9158377b35fb3"
    end
    on_intel do
      url "https://github.com/igorlino/justz/releases/download/v0.11.0/justz-0.11.0-darwin-amd64.tar.gz"
      sha256 "5ab61b502ea564e7e31df75339c236c58389fc247804cac32a34b6d9ea2a63a1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/igorlino/justz/releases/download/v0.11.0/justz-0.11.0-linux-arm64.tar.gz"
      sha256 "d9ffc8d83f7a92aeb7543f263090d8e7c17ff6f17f710ad11ff3c625eabe37c1"
    end
    on_intel do
      url "https://github.com/igorlino/justz/releases/download/v0.11.0/justz-0.11.0-linux-amd64.tar.gz"
      sha256 "fdef2b4d74f80603d26208d10d4bc1635737fe02d3f1e7a7645ee86a860a211a"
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
