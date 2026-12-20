cask "aftersight" do
  version "0.8.0"
  sha256 "59cc169685248c9403169effff1de27270a46c6e98c97e3eb961f190737dae9c"

  url "https://github.com/francescarpi/aftersight/releases/download/v#{version}/AfterSight-#{version}-macos-arm64.zip"
  name "AfterSight"
  desc "Review the changes in a git repository, file by file"
  homepage "https://github.com/francescarpi/aftersight"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on :macos

  app "AfterSight.app"
  binary "#{appdir}/AfterSight.app/Contents/MacOS/aftersight"

  zap trash: [
    "~/Library/Application Support/aftersight",
    "~/Library/Caches/dev.aftersight.app",
    "~/Library/Preferences/dev.aftersight.app.plist",
    "~/Library/Saved Application State/dev.aftersight.app.savedState",
  ]
end
