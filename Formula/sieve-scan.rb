class SieveScan < Formula
  desc "Finds secrets left in your code"
  homepage "https://sieve-scan.nafru.com/en/"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/0furkancolak/sieve-scan/releases/download/v0.2.0/sieve-scan-0.2.0-universal-apple-darwin.zip"
    sha256 "a71a9ffeb13028a75c19ab243d420f72dfbd3735e55a3a33e041b97c91a43736"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/0furkancolak/sieve-scan/releases/download/v0.2.0/sieve-scan-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "130ace6550fff5184f2034aea601a2dd85c1e0f9b2c7ca94b2935cb7cae90dbf"
  end

  def install
    bin.install "sieve-scan"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sieve-scan --version")
  end
end
