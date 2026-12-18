class Oodi < Formula
  desc "Persistent terminal workspace for desktop, browser, and mobile"
  homepage "https://github.com/oodi-dev/oodi"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.255/oodi-aarch64-apple-darwin"
      sha256 "c29209f42488338e1eaaf1326960b0dc7e86985967b5b932a94cf4812d933494"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.255/oodi-aarch64-unknown-linux-gnu"
      sha256 "ce2e684a667da193b75a06eb84d1508e43c1305786dc7d0e9df76aa31c5cc439"
    end
    on_intel do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.255/oodi-x86_64-unknown-linux-gnu"
      sha256 "6fc05249eee7c1a69c84b4a32bc1bf5197715c52051bdd6e8150f556ecf41cfc"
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
