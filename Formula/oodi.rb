class Oodi < Formula
  desc "Persistent terminal workspace for desktop, browser, and mobile"
  homepage "https://github.com/oodi-dev/oodi"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.272/oodi-aarch64-apple-darwin"
      sha256 "94038a6e688b2c80fc7ddbab2d49853fd5a94d61b04806c43f7c777a82e37b05"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.272/oodi-aarch64-unknown-linux-gnu"
      sha256 "d4656ca2d38cb2896a68b0cb7a235074d4d8a15d6e7b9f65ea2fe110f375d6da"
    end
    on_intel do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.272/oodi-x86_64-unknown-linux-gnu"
      sha256 "aa81a1bbfbdc654f40bc2cf596d5fc3fbc825e18e1c12721918efee62d6d2da1"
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
