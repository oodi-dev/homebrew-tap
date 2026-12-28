class Oodi < Formula
  desc "Persistent terminal workspace for desktop, browser, and mobile"
  homepage "https://github.com/oodi-dev/oodi"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.269/oodi-aarch64-apple-darwin"
      sha256 "4583a35c882151ca0c1e587cdde72250e29f2eb581d8be4d8a54cb2e19d94737"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.269/oodi-aarch64-unknown-linux-gnu"
      sha256 "ff93c18a391a6698c4cba459b1c13d2bb1201f3d8c71799991e4d99500905122"
    end
    on_intel do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.269/oodi-x86_64-unknown-linux-gnu"
      sha256 "8ebbceaa9b32286c8933dc47c7ae59e305545949914d24a20dca9da399f184df"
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
