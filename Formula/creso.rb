# Written by the CresoEdit release workflow from packaging/homebrew/creso.rb in cresohq/cresoedit.
# Change it there: the next release overwrites this file.
class Creso < Formula
  desc "Chat with coding agents in the terminal"
  homepage "https://github.com/cresohq/cresoedit"
  version "4.6.0"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/cresohq/cresoedit/releases/download/v4.6.0/creso-cli-4.6.0-macos-arm64.tar.gz"
      sha256 "6990ecd32cc33d28c50c7c7ed532016091334ac6275533d046156cfb3bbd1f95"
    end
    depends_on arch: :arm64
    depends_on macos: :ventura
  end

  on_linux do
    on_intel do
      url "https://github.com/cresohq/cresoedit/releases/download/v4.6.0/creso-cli-4.6.0-linux-x86_64.tar.gz"
      sha256 "fbfca89df08bcf6f93d1e33d7c0209f1c767d61ff2c84fcf14bd14ac462672b5"
    end
    on_arm do
      url "https://github.com/cresohq/cresoedit/releases/download/v4.6.0/creso-cli-4.6.0-linux-aarch64.tar.gz"
      sha256 "1bf5f146766cae39512d17239f18ef93ca0d54e32ef590c92bc45aa50f45695c"
    end
  end

  def install
    bin.install "creso"
    prefix.install "LICENSE.txt", "Third-Party-Notices"
  end

  test do
    assert_equal "creso #{version}", shell_output("#{bin}/creso --version").strip
    assert_match "claude", shell_output("#{bin}/creso --list-providers")
  end
end
