class RippleWatch < Formula
  desc "Reruns a command when files change"
  homepage "https://ripple-watch.nafru.com/en/"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/0furkancolak/ripple-watch/releases/download/v0.2.0/ripple-watch-0.2.0-universal-apple-darwin.zip"
    sha256 "3855e4ea4697fcf780c251f58c459bca0d1d59fb8be8485c0aca18c5d671b8cd"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/0furkancolak/ripple-watch/releases/download/v0.2.0/ripple-watch-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "924333a94dc8916245a74fb111c146fd1826cfe46bebba70be2f27e3f9a7bc20"
  end

  def install
    bin.install "ripple-watch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ripple-watch --version")
  end
end
