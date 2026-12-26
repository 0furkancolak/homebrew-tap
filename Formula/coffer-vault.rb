class CofferVault < Formula
  desc "Encrypted .env files"
  homepage "https://coffer-vault.nafru.com/en/"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/0furkancolak/coffer-vault/releases/download/v0.2.0/coffer-vault-0.2.0-universal-apple-darwin.zip"
    sha256 "9d1ed2ec66decacf7691083442d1e2494a35e32855acfeda117dcb6ad72b46c8"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/0furkancolak/coffer-vault/releases/download/v0.2.0/coffer-vault-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "72ef1a2ea1834c691a60a5b885ce9a217cbd95fdf85cce21468f3a8ba79ba997"
  end

  def install
    bin.install "coffer-vault"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/coffer-vault --version")
  end
end
