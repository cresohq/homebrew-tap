# Written by the CresoEdit release workflow from packaging/homebrew/cresocli.rb in cresohq/cresoedit.
# Change it there: the next release overwrites this file.
class Cresocli < Formula
  desc "Chat with coding agents in the terminal"
  homepage "https://github.com/cresohq/cresoedit"
  version "5.1.0"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/cresohq/cresoedit/releases/download/v5.1.0/cresocli-5.1.0-macos-arm64.tar.gz"
      sha256 "718a3d120f06bac8488b46d4a833de16145e2693a7cfbeaa8a63de45e4567d74"
    end
    depends_on arch: :arm64
    depends_on macos: :ventura
  end

  on_linux do
    on_intel do
      url "https://github.com/cresohq/cresoedit/releases/download/v5.1.0/cresocli-5.1.0-linux-x86_64.tar.gz"
      sha256 "b4dc18e7ae55347452e4c3b85a7a6cf52a167b44549f60ccfd5a0090d0fe20c9"
    end
    on_arm do
      url "https://github.com/cresohq/cresoedit/releases/download/v5.1.0/cresocli-5.1.0-linux-aarch64.tar.gz"
      sha256 "8f73c18fd0ca2c5dd9473140fbe159e8ba5b25dd7b8b888ef98f48c83e527055"
    end
  end

  def install
    bin.install "cresocli"
    prefix.install "LICENSE.txt", "Third-Party-Notices"
  end

  test do
    assert_equal "cresocli #{version}", shell_output("#{bin}/cresocli --version").strip
    assert_match "claude", shell_output("#{bin}/cresocli --list-providers")
  end
end
