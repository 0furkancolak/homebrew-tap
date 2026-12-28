cask "swale" do
  version "0.3.0"
  sha256 "0d9aafb4bc458b7d2349384b229e01b2d6114465ee0a2ee5f8bdd68bffb4291a"

  url "https://github.com/0furkancolak/swale/releases/download/v#{version}/swale-#{version}-universal-apple-darwin.dmg"
  name "Swale"
  desc "Every database, in one calm window"
  homepage "https://swale.nafru.com/en/"

  auto_updates true
  depends_on macos: ">= :big_sur"

  app "Swale.app"
  binary "#{appdir}/Swale.app/Contents/MacOS/swale"
end
