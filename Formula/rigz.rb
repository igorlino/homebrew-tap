class Rigz < Formula
  desc "Sets up and maintains a developer machine on macOS and WSL2"
  homepage "https://github.com/igorlino/rigz"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/igorlino/rigz/releases/download/v0.3.0/rigz-0.3.0-darwin-arm64.tar.gz"
      sha256 "41d2be60826abcdbf04aaf88063128e0da8953e148a277ddf29896f99988e73c"
    end
    on_intel do
      url "https://github.com/igorlino/rigz/releases/download/v0.3.0/rigz-0.3.0-darwin-amd64.tar.gz"
      sha256 "475b5691759a943bb109867adf8bc62ddd60d5b1dce2e7281be12afc54ba5359"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/igorlino/rigz/releases/download/v0.3.0/rigz-0.3.0-linux-arm64.tar.gz"
      sha256 "a8befb9db017f4e37169f5febb3f4c589fef1ffbfeda1ea7c0ceed632ac67ef6"
    end
    on_intel do
      url "https://github.com/igorlino/rigz/releases/download/v0.3.0/rigz-0.3.0-linux-amd64.tar.gz"
      sha256 "6760feb35ca59848dc101d08a6349a4f7e5f03f6b6df056a992760af6c6ae82a"
    end
  end

  depends_on "bash"
  depends_on "igorlino/tap/justz"
  depends_on "jq"
  depends_on "just"

  def install
    bin.install "rigz"
  end

  def caveats
    <<~EOS
      Set up this machine:
        rigz setup -n    # what it would do
        rigz setup
      A machine of the old tool (tz):
        rigz migrate -n
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rigz --version")
  end
end
