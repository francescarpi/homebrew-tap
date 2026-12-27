cask "awesomeb" do
  version "0.32.0-alpha"
  sha256 "8acaeddba3d220735062a37f4f3152d47a602a23f0468626167a1feb1dbd0bd6"

  url "https://github.com/francescarpi/awesomeb/releases/download/v#{version}/AwesomeB-#{version}-arm64.dmg"
  name "AwesomeB"
  desc "Chromium-based browser with isolated profiles and workspaces"
  homepage "https://github.com/francescarpi/awesomeb"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-[a-z]+)?)$/i)
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "AwesomeB.app"

  zap trash: [
    "~/Library/Application Support/AwesomeB",
    "~/Library/Caches/awesomeb-updater",
    "~/Library/Caches/com.farpi.awesomeb",
    "~/Library/Caches/com.farpi.awesomeb.ShipIt",
    "~/Library/HTTPStorages/com.farpi.awesomeb",
    "~/Library/Logs/AwesomeB",
    "~/Library/Preferences/com.farpi.awesomeb.plist",
    "~/Library/Saved Application State/com.farpi.awesomeb.savedState",
  ]
end
