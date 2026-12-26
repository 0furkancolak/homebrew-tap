class CitadelGateway < Formula
  desc "An API gateway for HTTP services"
  homepage "https://citadel-gateway.nafru.com/en/"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/0furkancolak/citadel-gateway/releases/download/v0.2.0/citadel-gateway-0.2.0-universal-apple-darwin.zip"
    sha256 "24b5321f6f45ba1790d886764073dafeacea3f23d58cd0998508deb8500d1103"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/0furkancolak/citadel-gateway/releases/download/v0.2.0/citadel-gateway-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "f06d7319d999b14ed97cfc1afd2275e71476a6fec07b37ee64609d38505ac6f6"
  end

  def install
    bin.install "citadel-gateway"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/citadel-gateway --version")
  end
end
