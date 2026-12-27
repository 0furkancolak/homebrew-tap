cask "river-logs" do
  version "0.2.0"
  sha256 "c041c3f071414ae310b00c9fbc0d52ece783afb1f40bccb88078ebc2ee3d2aca"

  url "https://github.com/0furkancolak/river-logs/releases/download/v#{version}/river-logs-#{version}-universal-apple-darwin.dmg"
  name "River Logs"
  desc "Many logs, one stream"
  homepage "https://river-logs.nafru.com/en/"

  depends_on macos: ">= :ventura"

  app "River Logs.app"
  binary "#{appdir}/River Logs.app/Contents/MacOS/river-logs"
end
