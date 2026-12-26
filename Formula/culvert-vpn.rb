class CulvertVpn < Formula
  desc "A small VPN between your devices"
  homepage "https://culvert-vpn.nafru.com/en/"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/0furkancolak/culvert-vpn/releases/download/v0.2.0/culvert-vpn-0.2.0-universal-apple-darwin.zip"
    sha256 "c4418370ba1a6cae73a6525ee4c1e299ea937198fe220c4a3fdef3f58e54cb6c"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/0furkancolak/culvert-vpn/releases/download/v0.2.0/culvert-vpn-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "c4cd36b4e083fccdfaa88010284ddfbdee7368e3e136c7b15f2eea38550ac8b3"
  end

  def install
    bin.install "culvert-vpn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/culvert-vpn --version")
  end
end
