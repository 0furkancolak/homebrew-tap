cask "tracelanes" do
  version "0.2.0"
  sha256 "a63324f928147eac9e1d011660720727a8314dd6a6e3db146a590506cfdc0908"

  url "https://github.com/0furkancolak/tracelanes/releases/download/v#{version}/tracelanes-#{version}-universal-apple-darwin.dmg"
  name "Tracelanes"
  desc "Which service slowed the request?"
  homepage "https://tracelanes.nafru.com/en/"

  depends_on macos: ">= :ventura"

  app "Tracelanes.app"
  binary "#{appdir}/Tracelanes.app/Contents/MacOS/tracelanes"
end
