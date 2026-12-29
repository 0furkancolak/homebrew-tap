class CargoSpeedup < Formula
  desc "A cargo extension for shorter Rust builds"
  homepage "https://cargo-speedup.nafru.com/en/"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/0furkancolak/cargo-speedup/releases/download/v0.3.0/cargo-speedup-0.3.0-universal-apple-darwin.zip"
    sha256 "229d1e4a13a5d5d3b033c95af86a9d8c64e1152ca3b633f70074763d88fa4bff"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/0furkancolak/cargo-speedup/releases/download/v0.3.0/cargo-speedup-0.3.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "53ba66867052029629269fd9c399e535b4bec86a94f1f8ac1e71b734bbc8b3cd"
  end

  def install
    bin.install "cargo-speedup"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cargo-speedup --version")
  end
end
