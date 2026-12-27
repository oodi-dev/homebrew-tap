class Oodi < Formula
  desc "Persistent terminal workspace for desktop, browser, and mobile"
  homepage "https://github.com/oodi-dev/oodi"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.266/oodi-aarch64-apple-darwin"
      sha256 "18133084ef1995d39e3d5d1513d314c0d043a83f2e90de52683944807cc5c4e5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.266/oodi-aarch64-unknown-linux-gnu"
      sha256 "0abbc8f9f2b16d79a2f7d9efc04dba2cd567f3dd6b461999404602dadfde4c24"
    end
    on_intel do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.266/oodi-x86_64-unknown-linux-gnu"
      sha256 "bed61b457b0405b6998daec16efbefee39bb2392ced5827bde687609b9e46e21"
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
