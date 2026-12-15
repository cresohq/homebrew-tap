cask "cresoedit" do
  version "3.2.0"
  sha256 "ed0dbdc3cc161f96886fc69b83889f47e24124f0544d3435d58f841c52bc9081"

  url "https://github.com/cresohq/cresoedit/releases/download/v#{version}/CresoEdit-v#{version}-macOS-arm64.zip"
  name "CresoEdit"
  desc "Native code editor with built-in coding agents"
  homepage "https://github.com/cresohq/cresoedit"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "CresoEdit.app"

  zap trash: [
    "~/Library/Application Support/cresoedit",
    "~/Library/Caches/dev.cresoedit.app",
    "~/Library/Preferences/dev.cresoedit.app.plist",
  ]
end
