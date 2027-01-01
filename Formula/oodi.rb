class Oodi < Formula
  desc "Persistent terminal workspace for desktop, browser, and mobile"
  homepage "https://github.com/oodi-dev/oodi"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.273/oodi-aarch64-apple-darwin"
      sha256 "554fc6ea9fe0c799eb353f30606cf8da99fdbcc95ee387141ad48d7874b872cb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.273/oodi-aarch64-unknown-linux-gnu"
      sha256 "a33d4cd3f213f2574d57a2b372b8a369c89a4785cf88b4aeb70436427d4693e4"
    end
    on_intel do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.273/oodi-x86_64-unknown-linux-gnu"
      sha256 "f6403bed31f87b35d7cf964bf9a93de92e45b958b231fcb0a65c0086f7917228"
    end
  end

  def install
    bin.install Dir["oodi-*"].first => "oodi"
  end

  def caveats
    <<~EOS
      The oodi cask installs this command too; install only one of them.
      A running background service keeps the old version until restarted:
        oodi restart
      If you installed it with an older oodi, re-run `oodi install` once so
      it follows future upgrades.
      Coming from btmux: its service and agent hooks stay behind. See
        https://github.com/oodi-dev/oodi/blob/main/CHANGELOG.md
      for moving your sessions and config over.
    EOS
  end

  test do
    assert_match "Browser-based tmux", shell_output("#{bin}/oodi --help")
  end
end
