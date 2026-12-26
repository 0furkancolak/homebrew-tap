cask "pulse-metrics" do
  version "0.2.0"
  sha256 "19f7175e4f1dc5d5ebe00e33554b29c737feae4dc51e2c30f40ed2ccc2298a35"

  url "https://github.com/0furkancolak/pulse-metrics/releases/download/v#{version}/pulse-metrics-#{version}-universal-apple-darwin.dmg"
  name "Pulse Metrics"
  desc "Metrics for your machine"
  homepage "https://pulse-metrics.nafru.com/en/"

  depends_on macos: ">= :ventura"

  app "Pulse Metrics.app"
  binary "#{appdir}/Pulse Metrics.app/Contents/MacOS/pulse-metrics"
end
