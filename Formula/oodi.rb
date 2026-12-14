class Oodi < Formula
  desc "Persistent terminal workspace for desktop, browser, and mobile"
  homepage "https://github.com/oodi-dev/oodi"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.252/oodi-aarch64-apple-darwin"
      sha256 "ecd71a52846b19fa10433829201b1d3c1fc57ba30096e8df329e8cae70f1418b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.252/oodi-aarch64-unknown-linux-gnu"
      sha256 "614d58f7eb1c134c752463f53f36c100cb44023df5db8b558496cd3f2c7d71a3"
    end
    on_intel do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.252/oodi-x86_64-unknown-linux-gnu"
      sha256 "f59f7b44f343c88dfb986b73f9ca092bcaf14191a10c386347ba2c1e360a310e"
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
