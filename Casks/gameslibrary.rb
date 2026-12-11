cask "gameslibrary" do
  version "1.0.0"
  sha256 "c68898faf5e5d1c838655f0f56dcb6fd08259afbf74cc137e44c002f72eb1ee4"

  url "https://downloads.gameslibrary.kotwave.hr/releases/v#{version}/GamesLibrary-#{version}.dmg"
  name "GamesLibrary"
  desc "Local-first personal video game library"
  homepage "https://gameslibrary.kotwave.hr/"

  livecheck do
    url "https://downloads.gameslibrary.kotwave.hr/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on arch: :arm64
  depends_on macos: ">= :monterey"

  app "GamesLibrary.app"

  zap trash: [
    "~/Library/Application Support/GamesLibrary",
    "~/Library/Caches/GamesLibrary",
  ]
end
