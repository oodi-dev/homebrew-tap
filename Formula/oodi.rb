class Oodi < Formula
  desc "Persistent terminal workspace for desktop, browser, and mobile"
  homepage "https://github.com/oodi-dev/oodi"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.264/oodi-aarch64-apple-darwin"
      sha256 "df98c333d807c911ff7ea9ab94910e175b5d6662e3998e544cd6be4656cca4d7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.264/oodi-aarch64-unknown-linux-gnu"
      sha256 "2594ac6b53cea7b9cc3bfc671dbe84cb88df530dba80ea58f9858fe428067c6e"
    end
    on_intel do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.264/oodi-x86_64-unknown-linux-gnu"
      sha256 "87ef65e038315d93e6bf46c78546eb15e4456bfded080f1a90778ad3cb16c92c"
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
