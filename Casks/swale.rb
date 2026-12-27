cask "swale" do
  version "0.2.0"
  sha256 "e79e94b79035bdce44072b2db9764380a63b61e3461fa78d56e267354e826867"

  url "https://github.com/0furkancolak/swale/releases/download/v#{version}/swale-#{version}-universal-apple-darwin.dmg"
  name "Swale"
  desc "Every database, in one calm window"
  homepage "https://swale.nafru.com/en/"

  depends_on macos: ">= :big_sur"

  app "Swale.app"
  binary "#{appdir}/Swale.app/Contents/MacOS/swale"
end
