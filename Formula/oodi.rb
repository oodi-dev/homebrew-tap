class Oodi < Formula
  desc "Persistent terminal workspace for desktop, browser, and mobile"
  homepage "https://github.com/oodi-dev/oodi"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.250/oodi-aarch64-apple-darwin"
      sha256 "32c902dee682ca895df3d8159494f55c848ad0cf9aba26c8677c7b85f6e7d5cd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.250/oodi-aarch64-unknown-linux-gnu"
      sha256 "f20b560d4a440203c6faf8b68ffd90d541fac8633aef5536d6961dd820673dc0"
    end
    on_intel do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.250/oodi-x86_64-unknown-linux-gnu"
      sha256 "11f06cc178c69190f67dc10bca02e82d8d6230787dcd0f4c7eb2c7c86c8c65cf"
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
