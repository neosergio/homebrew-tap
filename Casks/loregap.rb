cask "loregap" do
  version "0.4"
  sha256 "60c0d823bd0196bdfd8d62d605acb431950a644472c8b78abee72048959d1051"

  url "https://github.com/neosergio/loregap-releases/releases/download/v#{version}/LoreGap-#{version}.dmg"
  name "LoreGap"
  desc "Study trainer for the Claude Certified Developer certification"
  homepage "https://github.com/neosergio/loregap-releases"

  depends_on macos: :sonoma

  app "LoreGap.app"

  zap trash: "~/Library/Preferences/com.neosergio.loregap.plist"
end
