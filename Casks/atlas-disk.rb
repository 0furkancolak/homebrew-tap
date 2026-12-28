cask "atlas-disk" do
  version "0.4.0"
  sha256 "c9a58a9bb579397e373b018d7a33c6f82bf9379abec9cd2f5bfbe2c80a0845cf"

  url "https://github.com/0furkancolak/atlas-disk/releases/download/v#{version}/atlas-disk-#{version}-universal-apple-darwin.dmg"
  name "Atlas Disk"
  desc "What takes up space on your disk?"
  homepage "https://atlas-disk.nafru.com/en/"

  auto_updates true
  depends_on macos: ">= :ventura"

  app "Atlas Disk.app"
  binary "#{appdir}/Atlas Disk.app/Contents/MacOS/atlas-disk"
end
