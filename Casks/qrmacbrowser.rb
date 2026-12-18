cask "qrmacbrowser" do
  version "1.1.0"
  sha256 "df20a5f867128da36f123cb38fb561f460c0dcf797562adace195819cc9f4d34"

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
