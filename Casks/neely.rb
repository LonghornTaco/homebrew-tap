cask "neely" do
  version "1.4.0"
  sha256 "c41d349c0a2280a752190b202221f2b1a4e27c0b6f1f20d57bdb9202df4b6f0d"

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
