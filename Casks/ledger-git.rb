cask "ledger-git" do
  version "0.3.0"
  sha256 "da48ea4478627c31af7b3fe2ae2a2a1f0efe59c27a52348af5c3e8503ef13245"

  url "https://github.com/0furkancolak/ledger-git/releases/download/v#{version}/ledger-git-#{version}-universal-apple-darwin.dmg"
  name "Ledger Git"
  desc "A git client that never rewrites history"
  homepage "https://ledger-git.nafru.com/en/"

  auto_updates true
  depends_on macos: ">= :ventura"

  app "Ledger Git.app"
  binary "#{appdir}/Ledger Git.app/Contents/MacOS/ledger-git"
end
