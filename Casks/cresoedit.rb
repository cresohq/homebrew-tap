cask "cresoedit" do
  version "1.6.0"
  sha256 "561655479eb3131f5e36237280cf3f247f63137a8be11fd4fa69988b31eab569"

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
