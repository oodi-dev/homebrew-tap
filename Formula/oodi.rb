class Oodi < Formula
  desc "Persistent terminal workspace for desktop, browser, and mobile"
  homepage "https://github.com/oodi-dev/oodi"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.254/oodi-aarch64-apple-darwin"
      sha256 "29a576a00e4a69bcf56e291217e7b4922322013fce89634c67b1cad841c5a06a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.254/oodi-aarch64-unknown-linux-gnu"
      sha256 "13f86ff7aa0edfb7f3cafc11383ef5dc55a7fd916513fef1b4792f3f144e0e97"
    end
    on_intel do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.254/oodi-x86_64-unknown-linux-gnu"
      sha256 "71096c7fe744cef56665a01ded28754bdae605b8bd3ef04e1f4a8711f4b4e6e4"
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
