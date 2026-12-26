cask "atlas-disk" do
  version "0.2.0"
  sha256 "6b7df6e945bbea37a8d3691632e8be0ead6c9143b30f1614ca21935248df15e8"

  url "https://github.com/0furkancolak/atlas-disk/releases/download/v#{version}/atlas-disk-#{version}-universal-apple-darwin.dmg"
  name "Atlas Disk"
  desc "What takes up space on your disk?"
  homepage "https://atlas-disk.nafru.com/en/"

  depends_on macos: ">= :ventura"

  app "Atlas Disk.app"
  binary "#{appdir}/Atlas Disk.app/Contents/MacOS/atlas-disk"
end
