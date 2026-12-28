cask "tracelanes" do
  version "0.3.0"
  sha256 "e0525356596db9303994f7b0b8d1bb70a3c207f1c51c6de69dc1109285472a43"

  url "https://github.com/0furkancolak/tracelanes/releases/download/v#{version}/tracelanes-#{version}-universal-apple-darwin.dmg"
  name "Tracelanes"
  desc "Which service slowed the request?"
  homepage "https://tracelanes.nafru.com/en/"

  auto_updates true
  depends_on macos: ">= :ventura"

  app "Tracelanes.app"
  binary "#{appdir}/Tracelanes.app/Contents/MacOS/tracelanes"
end
