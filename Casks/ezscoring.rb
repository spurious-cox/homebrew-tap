cask "ezscoring" do
  version "2.0"
  sha256 "d91933e409d8865385d21b3dd621fe2c24332857e08fde15258e8f014ba654bd"

  url "https://github.com/spurious-cox/EZScore/releases/download/v#{version}/EZScoring-#{version}.dmg"
  name "EZScoring"
  desc "Scores any points-based competition from typed commands"
  homepage "https://github.com/spurious-cox/EZScore"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "EZScoring.app"

  zap trash: [
    "~/.EZScoring",
    "~/Library/Preferences/com.timmccoy.ezscoring.plist",
    "~/Library/Saved Application State/com.timmccoy.ezscoring.savedState",
  ]
end
