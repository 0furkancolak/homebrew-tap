cask "errand-api" do
  version "0.2.0"
  sha256 "c066368debf1001384aa025a3606d973368d296cd3c596ee5d8af716c6176a1c"

  url "https://github.com/0furkancolak/errand-api/releases/download/v#{version}/errand-api-#{version}-universal-apple-darwin.dmg"
  name "Errand API"
  desc "HTTP requests that live in files"
  homepage "https://errand-api.nafru.com/en/"

  depends_on macos: ">= :ventura"

  app "Errand API.app"
  binary "#{appdir}/Errand API.app/Contents/MacOS/errand-api"
end
