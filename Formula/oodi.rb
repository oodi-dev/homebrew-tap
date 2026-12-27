class Oodi < Formula
  desc "Persistent terminal workspace for desktop, browser, and mobile"
  homepage "https://github.com/oodi-dev/oodi"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.267/oodi-aarch64-apple-darwin"
      sha256 "81a176535268d0982be61910fe677df896eed092baf03064dffe21879f0349ef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.267/oodi-aarch64-unknown-linux-gnu"
      sha256 "667155ad7b529d3d70a788780f65ab754e80dd8ccfd7458b890ac9fc93c07dac"
    end
    on_intel do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.267/oodi-x86_64-unknown-linux-gnu"
      sha256 "65c571951ab8424292ce7314279ea0cedeb5f18d2b0915cf41e79a93f0160eab"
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
