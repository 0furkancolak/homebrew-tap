cask "caravan-services" do
  version "0.3.0"
  sha256 "47496fbd22993daa4f6eabff445bcfbb186027910276621dc9de7aa4511964e5"

  url "https://github.com/0furkancolak/caravan-services/releases/download/v#{version}/caravan-services-#{version}-universal-apple-darwin.dmg"
  name "Caravan Services"
  desc "Starts the services of your project together"
  homepage "https://caravan-services.nafru.com/en/"

  auto_updates true
  depends_on macos: ">= :ventura"

  app "Caravan Services.app"
  binary "#{appdir}/Caravan Services.app/Contents/MacOS/caravan-services"
end
