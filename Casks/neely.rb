cask "neely" do
  version "1.3.0"
  sha256 "e1c8dd7d9eaaeb0a6e800f7539cc6ca49c080a62282e4219dedc13fe5c6fd949"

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
