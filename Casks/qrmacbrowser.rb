cask "qrmacbrowser" do
  version "1.0.0"
  sha256 "c31e665ff1de751be8c48a08aad8af42551e4febc9f46fc4998b77960379a2c6"

  url "https://github.com/spurious-cox/qrmacbrowser/releases/download/v#{version}/QRMacBrowser-#{version}.dmg"
  name "QRMacBrowser"
  desc "Menu bar QR scanner that opens web links in your default browser"
  homepage "https://github.com/spurious-cox/qrmacbrowser"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "QRMacBrowser.app"

  uninstall quit: "com.timmccoy.QRMacBrowser"

  zap trash: "~/Library/Preferences/com.timmccoy.QRMacBrowser.plist"
end
