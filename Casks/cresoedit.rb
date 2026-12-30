cask "cresoedit" do
  version "5.0.0"
  sha256 "48b12672db84c4f77603c6c2b8d2b4408fb8d0ad6482287f6a73fb41655feab7"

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
