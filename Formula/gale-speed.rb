class GaleSpeed < Formula
  desc "Network speed between two machines"
  homepage "https://gale-speed.nafru.com/en/"
  version "0.4.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/0furkancolak/gale-speed/releases/download/v0.4.0/gale-speed-0.4.0-universal-apple-darwin.zip"
    sha256 "be68b9cd3ca23f6febf207df9ea48ebcd157cb35e61a1436d59305823fb605dd"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/0furkancolak/gale-speed/releases/download/v0.4.0/gale-speed-0.4.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "91ffeedcc38aa98566cebe29ef18750aeba27e65263b840e92ac4792d1462630"
  end

  def install
    bin.install "gale-speed"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gale-speed --version")
  end
end
