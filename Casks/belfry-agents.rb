cask "belfry-agents" do
  version "0.3.0"
  sha256 "1307278690a79fecf4476a98eec678f2d7937cb5c9ba0d5bbb1ac5cec6397524"

  url "https://github.com/0furkancolak/belfry-agents/releases/download/v#{version}/belfry-agents-#{version}-universal-apple-darwin.dmg"
  name "Belfry Agents"
  desc "All your coding agents in one list"
  homepage "https://belfry-agents.nafru.com/en/"

  auto_updates true
  depends_on macos: ">= :ventura"

  app "Belfry Agents.app"
  binary "#{appdir}/Belfry Agents.app/Contents/MacOS/belfry-agents"
end
