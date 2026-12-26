class Oodi < Formula
  desc "Persistent terminal workspace for desktop, browser, and mobile"
  homepage "https://github.com/oodi-dev/oodi"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.265/oodi-aarch64-apple-darwin"
      sha256 "77d141bfb14f544c193fedf644fee30d9075e68e6d8d024b94ad3d1fe6de160e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.265/oodi-aarch64-unknown-linux-gnu"
      sha256 "bbe6fd5d8bd533b025e0f10616f60acfe404ddf8aee5119940fc6c58e3e0885f"
    end
    on_intel do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.265/oodi-x86_64-unknown-linux-gnu"
      sha256 "8c79144f46fb8fb1e62e2af8960e6c065209ca850aed780414df0b30ce7396af"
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
