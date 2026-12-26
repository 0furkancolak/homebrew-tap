class CompassSearch < Formula
  desc "Fast search through files"
  homepage "https://compass-search.nafru.com/en/"
  version "0.1.1"
  license "MIT"

  on_macos do
    url "https://github.com/0furkancolak/compass-search/releases/download/v0.1.1/compass-search-0.1.1-universal-apple-darwin.zip"
    sha256 "59607b36a4213ab29381f0849f4febe40b6345992b64b1193ad8204f45d22406"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/0furkancolak/compass-search/releases/download/v0.1.1/compass-search-0.1.1-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "fa066dd9a3e4a24faef9a3703ccb7176fe0ec72a83003649c9e91db0c7f4e22e"
  end

  def install
    bin.install "compass-search"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/compass-search --version")
  end
end
