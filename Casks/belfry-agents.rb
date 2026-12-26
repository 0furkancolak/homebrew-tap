cask "belfry-agents" do
  version "0.2.0"
  sha256 "a3c6595e7b280fc3481d87d1ab9e4883722fde1a18c3480e307b9030962f22f2"

  url "https://github.com/0furkancolak/belfry-agents/releases/download/v#{version}/belfry-agents-#{version}-universal-apple-darwin.dmg"
  name "Belfry Agents"
  desc "All your coding agents in one list"
  homepage "https://belfry-agents.nafru.com/en/"

  depends_on macos: ">= :ventura"

  app "Belfry Agents.app"
  binary "#{appdir}/Belfry Agents.app/Contents/MacOS/belfry-agents"
end
