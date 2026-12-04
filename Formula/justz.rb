class Justz < Formula
  desc "Help, checks and shims for just"
  homepage "https://github.com/igorlino/justz"
  version "0.12.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/igorlino/justz/releases/download/v0.12.0/justz-0.12.0-darwin-arm64.tar.gz"
      sha256 "3c32a679b1b8ef767519d4a2282ebf5bc0f3bd6dc5e8196dec56d25626d73145"
    end
    on_intel do
      url "https://github.com/igorlino/justz/releases/download/v0.12.0/justz-0.12.0-darwin-amd64.tar.gz"
      sha256 "5d7e16bd78dfeb849bde73f08c75bfe3400540a105cdbff456ab9e39b1e39905"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/igorlino/justz/releases/download/v0.12.0/justz-0.12.0-linux-arm64.tar.gz"
      sha256 "9455f8a94066bf9edcde1bb4fb1806b574a734704840a6b90c98c31e6035d271"
    end
    on_intel do
      url "https://github.com/igorlino/justz/releases/download/v0.12.0/justz-0.12.0-linux-amd64.tar.gz"
      sha256 "8344fe1e11c0f9478be259633af205e0b7aea0262931bd0904818af31ba8b7cc"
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
