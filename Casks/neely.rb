cask "neely" do
  version "1.3.1"
  sha256 "065e4d2326050ddbf180eb7a63e2e9ef195cfa006e196f2b62967d9ef9a33151"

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
