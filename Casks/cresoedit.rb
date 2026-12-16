cask "cresoedit" do
  version "3.3.0"
  sha256 "4195aa574cab6683d990d62d91b14d5c893cac0bd78e377012c4dbc36e50294e"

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
