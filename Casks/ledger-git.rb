cask "ledger-git" do
  version "0.2.0"
  sha256 "5b4771c29a9eb8283427568a5f287b050e0afa377fbb2607978cd80540cd74dd"

  url "https://github.com/0furkancolak/ledger-git/releases/download/v#{version}/ledger-git-#{version}-universal-apple-darwin.dmg"
  name "Ledger Git"
  desc "A git client that never rewrites history"
  homepage "https://ledger-git.nafru.com/en/"

  depends_on macos: ">= :ventura"

  app "Ledger Git.app"
  binary "#{appdir}/Ledger Git.app/Contents/MacOS/ledger-git"
end
