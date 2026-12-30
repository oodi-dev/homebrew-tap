class Oodi < Formula
  desc "Persistent terminal workspace for desktop, browser, and mobile"
  homepage "https://github.com/oodi-dev/oodi"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.271/oodi-aarch64-apple-darwin"
      sha256 "de722ad04a374724843670170702fdea84c469c99cb73c79734bcf0f508913e7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.271/oodi-aarch64-unknown-linux-gnu"
      sha256 "8b7e66d8f0a14786967a97d2585c1ad2f6a1b160cafb7acb4a30af4da410ba93"
    end
    on_intel do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.271/oodi-x86_64-unknown-linux-gnu"
      sha256 "085bf02fea78c31711343fd2d2be7cb3c99b45a86c79450620789f3ebfd9f1b1"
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
