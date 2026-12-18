cask "qrmacbrowser" do
  version "1.1.1"
  sha256 "b23767bb14d6160f6fd6292384ed0b1f0be4763dfb096a5fd7d1be92f2c63774"

  url "https://github.com/spurious-cox/qrmacbrowser/releases/download/v#{version}/QRMacBrowser-#{version}.dmg"
  name "QRMacBrowser"
  desc "Menu bar QR scanner that opens web links in your default browser"
  homepage "https://github.com/spurious-cox/qrmacbrowser"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "QRMacBrowser.app"

  uninstall quit: "com.timmccoy.QRMacBrowser"

  zap trash: "~/Library/Preferences/com.timmccoy.QRMacBrowser.plist"
end
