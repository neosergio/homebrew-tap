cask "loregap" do
  version "0.5"
  sha256 "fea845f6ef90eb8da12e57a523859f84d37819ce84766d93149d28b2f63c5e2a"

  url "https://github.com/neosergio/loregap-releases/releases/download/v#{version}/LoreGap-#{version}.dmg"
  name "LoreGap"
  desc "Study trainer for the Claude Certified Developer certification"
  homepage "https://github.com/neosergio/loregap-releases"

  depends_on macos: :sonoma

  app "LoreGap.app"

  zap trash: [
    "~/Library/Application Support/com.neosergio.loregap",
    "~/Library/Preferences/com.neosergio.loregap.plist",
  ]
end
