cask "errand-api" do
  version "0.3.0"
  sha256 "995bfb34ed1ad07f7ce292b255cb3451aa59aa5b6c2ea0379d2aafb2dd93dca2"

  url "https://github.com/0furkancolak/errand-api/releases/download/v#{version}/errand-api-#{version}-universal-apple-darwin.dmg"
  name "Errand API"
  desc "HTTP requests that live in files"
  homepage "https://errand-api.nafru.com/en/"

  auto_updates true
  depends_on macos: ">= :ventura"

  app "Errand API.app"
  binary "#{appdir}/Errand API.app/Contents/MacOS/errand-api"
end
