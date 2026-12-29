cask "swale" do
  version "0.4.1"
  sha256 "e73a57ab122db62238e8bde115636762e1dc41cad69522fbefff677e2c57c612"

  url "https://github.com/0furkancolak/swale/releases/download/v#{version}/swale-#{version}-universal-apple-darwin.dmg"
  name "Swale"
  desc "Every database, in one calm window"
  homepage "https://swale.nafru.com/en/"

  auto_updates true
  depends_on macos: ">= :big_sur"

  app "Swale.app"
  binary "#{appdir}/Swale.app/Contents/MacOS/swale"
end
