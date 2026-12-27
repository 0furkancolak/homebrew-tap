class CargoSpeedup < Formula
  desc "A cargo extension for shorter Rust builds"
  homepage "https://cargo-speedup.nafru.com/en/"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/0furkancolak/cargo-speedup/releases/download/v0.2.0/cargo-speedup-0.2.0-universal-apple-darwin.zip"
    sha256 "c3f9df0fa1945f7d17c0fc048a9ff707c031947ec69d979093289145dc983d7f"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/0furkancolak/cargo-speedup/releases/download/v0.2.0/cargo-speedup-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "9ea851fe30412497007e22da7d6f9282d433dd8c6b7268c324ac98ee4a19ef0f"
  end

  def install
    bin.install "cargo-speedup"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cargo-speedup --version")
  end
end
