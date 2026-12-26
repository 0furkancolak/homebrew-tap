class BeaconUptime < Formula
  desc "A monitor that tells you when a site is down"
  homepage "https://beacon-uptime.nafru.com/en/"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/0furkancolak/beacon-uptime/releases/download/v0.2.0/beacon-uptime-0.2.0-universal-apple-darwin.zip"
    sha256 "681c02f04e2ea948a32285175c52b6d6c6e8cb94c056264f19fd1e28d937cb5f"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/0furkancolak/beacon-uptime/releases/download/v0.2.0/beacon-uptime-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "b2d79f0410e11a94c36cd5375678261cbbf22405991675af5f675e2d85d7e3c2"
  end

  def install
    bin.install "beacon-uptime"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/beacon-uptime --version")
  end
end
