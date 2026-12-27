cask "cresoedit" do
  version "4.6.0"
  sha256 "0e100366e3f724eb15a8c3d94c468e914677804bda2f79012b887b5151d07340"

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
