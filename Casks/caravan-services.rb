cask "caravan-services" do
  version "0.2.0"
  sha256 "8b127e6b02775f90574695e139b396ce6c087cf6983d1f9ae5c908621b68967b"

  url "https://github.com/0furkancolak/caravan-services/releases/download/v#{version}/caravan-services-#{version}-universal-apple-darwin.dmg"
  name "Caravan Services"
  desc "Starts the services of your project together"
  homepage "https://caravan-services.nafru.com/en/"

  depends_on macos: ">= :ventura"

  app "Caravan Services.app"
  binary "#{appdir}/Caravan Services.app/Contents/MacOS/caravan-services"
end
