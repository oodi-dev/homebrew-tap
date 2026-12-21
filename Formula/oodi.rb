class Oodi < Formula
  desc "Persistent terminal workspace for desktop, browser, and mobile"
  homepage "https://github.com/oodi-dev/oodi"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.261/oodi-aarch64-apple-darwin"
      sha256 "e78a3cf8f8e9ceb14e6b60f4eadf6b4bf76b48744738785843ba24736cdfeee4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.261/oodi-aarch64-unknown-linux-gnu"
      sha256 "2cafc6f52410b1c28947bdc24a92ad41917721deadc8ad9650e2db95aac1fabd"
    end
    on_intel do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.261/oodi-x86_64-unknown-linux-gnu"
      sha256 "54b3a654fe838c10617d3b88e6e8091ed1b45d887fba6a7b9b7491b8db041995"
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
