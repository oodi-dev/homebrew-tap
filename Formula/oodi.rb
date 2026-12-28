class Oodi < Formula
  desc "Persistent terminal workspace for desktop, browser, and mobile"
  homepage "https://github.com/oodi-dev/oodi"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.268/oodi-aarch64-apple-darwin"
      sha256 "1cc3193274416258d6389266f5785063a92eedecf6956327609e24645606d327"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.268/oodi-aarch64-unknown-linux-gnu"
      sha256 "77a6dea8e1175afa8faf68361524daf70317775004a43f47fd5cbbbaabbc2cff"
    end
    on_intel do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.268/oodi-x86_64-unknown-linux-gnu"
      sha256 "1223a73485588fe048a92871dcacd57bcd1b6ddadda737438646a05174532ad7"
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
