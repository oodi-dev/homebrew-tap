class Oodi < Formula
  desc "Persistent terminal workspace for desktop, browser, and mobile"
  homepage "https://github.com/oodi-dev/oodi"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.257/oodi-aarch64-apple-darwin"
      sha256 "6a65d2aefdf352c9bf4e950e048801b6d743db1641d07fc98cfb433cde8aede6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.257/oodi-aarch64-unknown-linux-gnu"
      sha256 "cbbc41fa6c797a2b85b9e39c3355e8ea1b717f2ac12e98c5a3572a2f18228555"
    end
    on_intel do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.257/oodi-x86_64-unknown-linux-gnu"
      sha256 "6f74d57d0d0af800dc4b08ae8c55c3f577c3b32dad8ed65a6b282a5efdfec173"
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
