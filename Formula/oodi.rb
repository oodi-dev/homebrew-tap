class Oodi < Formula
  desc "Persistent terminal workspace for desktop, browser, and mobile"
  homepage "https://github.com/oodi-dev/oodi"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.256/oodi-aarch64-apple-darwin"
      sha256 "845f74566783016a969ed0691fd5ba7110354903c8ba3fde2d27019ef8d31b41"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.256/oodi-aarch64-unknown-linux-gnu"
      sha256 "be750a065a05dc37bc9dc47d7507ec6c039b3d5dc9336433df7de15a25f84095"
    end
    on_intel do
      url "https://github.com/oodi-dev/oodi/releases/download/v0.0.256/oodi-x86_64-unknown-linux-gnu"
      sha256 "c7b21188d77ce84fbceb1276c87579c2aa06b93842d6a9289dc0b185bcefc8ac"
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
