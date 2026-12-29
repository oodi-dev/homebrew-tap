class Oodi < Formula
  desc "Persistent terminal workspace for desktop, browser, and mobile"
  homepage "https://github.com/oodi-dev/oodi"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.270/oodi-aarch64-apple-darwin"
      sha256 "e53b2b41e4c708ac9ee24a9fb2ffb9993b02546e73b943640d552dc8fcc4267c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.270/oodi-aarch64-unknown-linux-gnu"
      sha256 "bd07c8f86acf8e042360663073683ff34b720f4bfcb6bc7b0eefc880ab7e9a6b"
    end
    on_intel do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.270/oodi-x86_64-unknown-linux-gnu"
      sha256 "932062a34ba593ea8efe71c1ee5929496b29847a9f8e5804061a786fa75e3e85"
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
