cask "noonly" do
  version "0.11"
  sha256 "1800dfee06ef1e1ae6b5f229b9ba1295a0b9421a492cdcb97da617439e4b2ea6"

  url "https://github.com/neosergio/noonly-releases/releases/download/v#{version}/Noonly-#{version}.dmg"
  name "Noonly"
  desc "Work memory stored in Markdown worklogs"
  homepage "https://github.com/neosergio/noonly-releases"

  depends_on macos: :sonoma

  app "Noonly.app"

  zap trash: "~/Library/Preferences/com.neosergio.noonly.plist"
end
