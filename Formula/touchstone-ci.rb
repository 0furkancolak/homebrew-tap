class TouchstoneCi < Formula
  desc "Local CI for every commit"
  homepage "https://touchstone-ci.nafru.com/en/"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/0furkancolak/touchstone-ci/releases/download/v0.2.0/touchstone-ci-0.2.0-universal-apple-darwin.zip"
    sha256 "b43cdde602826bbddafcbb3af3a18e848fc35d7dffaacd226a94d360fbc9efd1"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/0furkancolak/touchstone-ci/releases/download/v0.2.0/touchstone-ci-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "de8da9ad145dff489b504e1ffc90d0a9f25d693e671a6a69a0ca8d77c5e55496"
  end

  def install
    bin.install "touchstone-ci"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/touchstone-ci --version")
  end
end
