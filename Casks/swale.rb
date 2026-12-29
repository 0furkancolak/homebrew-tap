cask "swale" do
  version "0.4.0"
  sha256 "c8f6fdfba352d903d25454acff798a62f7a173cdfca7f79e59850bb076514350"

  url "https://github.com/0furkancolak/swale/releases/download/v#{version}/swale-#{version}-universal-apple-darwin.dmg"
  name "Swale"
  desc "Every database, in one calm window"
  homepage "https://swale.nafru.com/en/"

  auto_updates true
  depends_on macos: ">= :big_sur"

  app "Swale.app"
  binary "#{appdir}/Swale.app/Contents/MacOS/swale"
end
