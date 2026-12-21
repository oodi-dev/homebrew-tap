class Oodi < Formula
  desc "Persistent terminal workspace for desktop, browser, and mobile"
  homepage "https://github.com/oodi-dev/oodi"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.260/oodi-aarch64-apple-darwin"
      sha256 "26a71a33e05b19079a9bd0cae6f7aa6bb42db4a670014bbdaaba3d95ecbf7fa4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.260/oodi-aarch64-unknown-linux-gnu"
      sha256 "3533436e4f1d912414bce1892241193ae72bcbfc059de9f8910bcf6a1de88382"
    end
    on_intel do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.260/oodi-x86_64-unknown-linux-gnu"
      sha256 "16b2390205722ba60b58565b8797390fd177b7e5bd2f19740e417654b9b397ef"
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
