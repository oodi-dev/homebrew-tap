class Oodi < Formula
  desc "Persistent terminal workspace for desktop, browser, and mobile"
  homepage "https://github.com/oodi-dev/oodi"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.253/oodi-aarch64-apple-darwin"
      sha256 "e4ddd0a01854e375a822e56c645dda36819131966531e50ba2de67e1c1b4cd44"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.253/oodi-aarch64-unknown-linux-gnu"
      sha256 "14d79345cbdb0157b252ce66e4375584928a3235d6b7d965fb9f0d2a02bc8c95"
    end
    on_intel do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.253/oodi-x86_64-unknown-linux-gnu"
      sha256 "465d6392b06d665b86428b0a3a24b2fec5dc0a6d26ecc1089ab1d9aa8d1f5a73"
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
