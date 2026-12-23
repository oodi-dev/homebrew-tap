class Oodi < Formula
  desc "Persistent terminal workspace for desktop, browser, and mobile"
  homepage "https://github.com/oodi-dev/oodi"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.263/oodi-aarch64-apple-darwin"
      sha256 "121dab6971f3d7e3be10be3c4fb0db88e350536fde11a8412c346b4e68178e54"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.263/oodi-aarch64-unknown-linux-gnu"
      sha256 "3f251369d24a8e68e8000b6338734a2725ca915b514ef8cf2c3a4fc7de4a71c2"
    end
    on_intel do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.263/oodi-x86_64-unknown-linux-gnu"
      sha256 "e1758164aaefb7e06ab638d8d0fbf814b23647693a73ccfbf4817a548931418a"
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
