cask "aftersight" do
  version "0.10.0"
  sha256 "61ae1f56d22f280aac67c555f8c757f271c3cbf64d902a2103aa790983ea997c"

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
