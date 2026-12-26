class LimpidLint < Formula
  desc "A linter for readable Rust"
  homepage "https://limpid-lint.nafru.com/en/"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/0furkancolak/limpid-lint/releases/download/v0.2.0/limpid-lint-0.2.0-universal-apple-darwin.zip"
    sha256 "4b87b14f7cd842e21606a36b31cab7ddeddaa6e2101472b8f9844ee551d5b994"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/0furkancolak/limpid-lint/releases/download/v0.2.0/limpid-lint-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "0cdf5b4784d73dd33a3289de14e759095ed291d4591bf2c994dbae069a0d8106"
  end

  def install
    bin.install "limpid-lint"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/limpid-lint --version")
  end
end
