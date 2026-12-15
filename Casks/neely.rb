cask "neely" do
  version "1.5.1"
  sha256 "a2f7d6d22a06afee7d29bb087ac0aa09e7c73029b29214be86cedebe435ffb5e"

  url "https://github.com/LonghornTaco/neely/releases/download/v#{version}/neely-#{version}-arm64.dmg"
  name "neely"
  desc "Dashboard for running several AI coding agent sessions side by side"
  homepage "https://github.com/LonghornTaco/neely"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64

  app "neely.app"
  binary "#{appdir}/neely.app/Contents/Resources/cli/neely"

  zap trash: [
    "~/Library/Application Support/neely",
    "~/Library/Caches/neely-updater",
    "~/Library/Preferences/com.longhorntaco.neely.plist",
    "~/Library/Saved Application State/com.longhorntaco.neely.savedState",
  ]
end
