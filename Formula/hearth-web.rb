class HearthWeb < Formula
  desc "Serves a folder as a website"
  homepage "https://hearth-web.nafru.com/en/"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/0furkancolak/hearth-web/releases/download/v0.2.0/hearth-web-0.2.0-universal-apple-darwin.zip"
    sha256 "3e007d8b43965a677028bb2833db8b04ca59e7c815cc2ce3e41707e520655b20"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/0furkancolak/hearth-web/releases/download/v0.2.0/hearth-web-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "9f1b3bcbc16316954dc7a46c828669f259e4b535c4c1cf716f6cd127365d8dd6"
  end

  def install
    bin.install "hearth-web"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hearth-web --version")
  end
end
