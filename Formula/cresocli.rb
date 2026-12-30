# Written by the CresoEdit release workflow from packaging/homebrew/cresocli.rb in cresohq/cresoedit.
# Change it there: the next release overwrites this file.
class Cresocli < Formula
  desc "Chat with coding agents in the terminal"
  homepage "https://github.com/cresohq/cresoedit"
  version "5.0.0"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/cresohq/cresoedit/releases/download/v5.0.0/cresocli-5.0.0-macos-arm64.tar.gz"
      sha256 "d09e42761b26a0a07e551c17e36a5245db43c39896cbf461b4aec7de9663e8e8"
    end
    depends_on arch: :arm64
    depends_on macos: :ventura
  end

  on_linux do
    on_intel do
      url "https://github.com/cresohq/cresoedit/releases/download/v5.0.0/cresocli-5.0.0-linux-x86_64.tar.gz"
      sha256 "9edd7e5005d1b08a6f3357a12eaf76e3ebfede2e3cd47e6bfcd1307ea347f66d"
    end
    on_arm do
      url "https://github.com/cresohq/cresoedit/releases/download/v5.0.0/cresocli-5.0.0-linux-aarch64.tar.gz"
      sha256 "cdabf56e726f82426ec478d2254d5ae91cc016b2c5cbcfb7b82c2bc97b44fae0"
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
