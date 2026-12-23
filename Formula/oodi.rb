class Oodi < Formula
  desc "Persistent terminal workspace for desktop, browser, and mobile"
  homepage "https://github.com/oodi-dev/oodi"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.262/oodi-aarch64-apple-darwin"
      sha256 "b056f0331825a71ac41bc7f8faa0f27b7e9dc7a9ad7d285cbfd555b327b029ac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.262/oodi-aarch64-unknown-linux-gnu"
      sha256 "6a1c9d8a559e813d67c6c309f8d69e68d7ccdb72271506f6e9019debe55bafdc"
    end
    on_intel do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.262/oodi-x86_64-unknown-linux-gnu"
      sha256 "5dea45f6dc48944a4edd5534bb0076bdada8e6cd9c0ff7c3065312414d709f65"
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
