cask "atlas-disk" do
  version "0.3.0"
  sha256 "8d5fc3ef8ca78821a430cedcfd916b67a20fd0cd4fd6b4b9072c56432090f456"

  url "https://github.com/0furkancolak/atlas-disk/releases/download/v#{version}/atlas-disk-#{version}-universal-apple-darwin.dmg"
  name "Atlas Disk"
  desc "What takes up space on your disk?"
  homepage "https://atlas-disk.nafru.com/en/"

  depends_on macos: ">= :ventura"

  app "Atlas Disk.app"
  binary "#{appdir}/Atlas Disk.app/Contents/MacOS/atlas-disk"
end
