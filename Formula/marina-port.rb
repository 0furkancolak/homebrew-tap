class MarinaPort < Formula
  desc "Which process holds the port?"
  homepage "https://marina-port.nafru.com/en/"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/0furkancolak/marina-port/releases/download/v0.2.0/marina-port-0.2.0-universal-apple-darwin.zip"
    sha256 "8d3a5a571fe770251405d9672864b0ccf1e1515186db5530b3bcdc7b55f51a0c"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/0furkancolak/marina-port/releases/download/v0.2.0/marina-port-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "1208246b43fcf5bd5b921ff7d7fd6b9a70cb17d319141e9bebd128e112953f41"
  end

  def install
    bin.install "marina-port"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/marina-port --version")
  end
end
