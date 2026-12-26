class CompassSearch < Formula
  desc "Fast search through files"
  homepage "https://compass-search.nafru.com/en/"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/0furkancolak/compass-search/releases/download/v0.2.0/compass-search-0.2.0-universal-apple-darwin.zip"
    sha256 "21756ef085316925ac847c0235e0a33d8ec0e74eb3a635b2f3e75984db9d9329"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/0furkancolak/compass-search/releases/download/v0.2.0/compass-search-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "c78553235cba5bb3a6b88ee4f29bea310e13435bd77faaf40d660295296d4581"
  end

  def install
    bin.install "compass-search"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/compass-search --version")
  end
end
