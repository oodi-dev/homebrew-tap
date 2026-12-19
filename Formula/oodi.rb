class Oodi < Formula
  desc "Persistent terminal workspace for desktop, browser, and mobile"
  homepage "https://github.com/oodi-dev/oodi"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.259/oodi-aarch64-apple-darwin"
      sha256 "cbeaf8f0328cd7925e949d80ffdd0f5d2d019854bcc11a803088124b9ebcb30a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.259/oodi-aarch64-unknown-linux-gnu"
      sha256 "8e33bdcf58980ff1a60fc96aec31da95bc635aa42e3d8afd25e5f6db6abb2a5a"
    end
    on_intel do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.259/oodi-x86_64-unknown-linux-gnu"
      sha256 "45e663cc049178a260f610010c9864c312784187d40eb2583b5e6e1760f830b4"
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
