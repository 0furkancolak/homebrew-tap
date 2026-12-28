cask "river-logs" do
  version "0.3.0"
  sha256 "27ad7652c4e12e4f7eff280f9c51953d5d0575d9062a60a407e4248848076851"

  url "https://github.com/0furkancolak/river-logs/releases/download/v#{version}/river-logs-#{version}-universal-apple-darwin.dmg"
  name "River Logs"
  desc "Many logs, one stream"
  homepage "https://river-logs.nafru.com/en/"

  auto_updates true
  depends_on macos: ">= :ventura"

  app "River Logs.app"
  binary "#{appdir}/River Logs.app/Contents/MacOS/river-logs"
end
