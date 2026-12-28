cask "pulse-metrics" do
  version "0.3.0"
  sha256 "7bbb36f0cbe2aed001fe6106800ca40b94c2fcc5bc6159f07ff24e01b26c450a"

  url "https://github.com/0furkancolak/pulse-metrics/releases/download/v#{version}/pulse-metrics-#{version}-universal-apple-darwin.dmg"
  name "Pulse Metrics"
  desc "Metrics for your machine"
  homepage "https://pulse-metrics.nafru.com/en/"

  auto_updates true
  depends_on macos: ">= :ventura"

  app "Pulse Metrics.app"
  binary "#{appdir}/Pulse Metrics.app/Contents/MacOS/pulse-metrics"
end
