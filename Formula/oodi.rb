class Oodi < Formula
  desc "Persistent terminal workspace for desktop, browser, and mobile"
  homepage "https://github.com/oodi-dev/oodi"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.251/oodi-aarch64-apple-darwin"
      sha256 "937c5c7367f51c20196da8d46c418327a1925b7409abe314d16d699c1aaf2b17"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.251/oodi-aarch64-unknown-linux-gnu"
      sha256 "cd52f9b2a1e9e6806b77b25c1512c17b8d2498b021ec90819b96efe631fffb95"
    end
    on_intel do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.251/oodi-x86_64-unknown-linux-gnu"
      sha256 "3508751830cccffde41593810b4b90342f278ddc87cec7f847e2f4bec9bbb06f"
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
