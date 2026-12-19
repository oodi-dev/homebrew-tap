class Oodi < Formula
  desc "Persistent terminal workspace for desktop, browser, and mobile"
  homepage "https://github.com/oodi-dev/oodi"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.258/oodi-aarch64-apple-darwin"
      sha256 "0397730e23847c506fabb630b82b2f2e8843ed947457235ee48f8a26f49ad4cd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.258/oodi-aarch64-unknown-linux-gnu"
      sha256 "8b74f00086f7c5c862363a7cc727bf9423fccf7617fbbe7a7f7c9ee0633202d7"
    end
    on_intel do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.258/oodi-x86_64-unknown-linux-gnu"
      sha256 "7319d1b8db80a26daa6765ea91ff732c221a3ecfec91a1d8caceb461167c598f"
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
