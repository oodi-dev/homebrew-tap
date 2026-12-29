cask "oodi" do
  version "0.0.270"
  sha256 "c14d3911a22f88084d8de3e2bd40471819c81fdb48fd34be8319d2ea8b23ce6b"

  url "https://github.com/oodi-dev/oodi/releases/download/v#{version}/oodi-desktop-aarch64-apple-darwin.zip"
  name "oodi"
  desc "Desktop client for oodi"
  homepage "https://github.com/oodi-dev/oodi"

  depends_on arch: :arm64
  depends_on :macos

  app "oodi.app"
  binary "#{appdir}/oodi.app/Contents/MacOS/oodi"

  zap trash: [
    "~/Library/Application Support/oodi-desktop",
    "~/Library/Application Support/com.oodi-dev.desktop",
    "~/Library/Caches/oodi-desktop",
    "~/Library/Caches/com.oodi-dev.desktop",
    "~/Library/WebKit/oodi-desktop",
    "~/Library/WebKit/com.oodi-dev.desktop",
  ]
end
