cask "neely" do
  version "1.5.0"
  sha256 "b9540586fd90927ebe119457b75915fbf62ed5512fd6a26ec90e808a5fb26340"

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
