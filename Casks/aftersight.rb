cask "aftersight" do
  version "0.13.0"
  sha256 "225f82556395873ae3354347902b885c489b1600bee14dbc2dd22b2f95a3436d"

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
