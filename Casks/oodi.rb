cask "oodi" do
  version "0.0.271"
  sha256 "0d98a784bb456c133b452e326ca9a3dc47bd0871993061e4775de3f493df4207"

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
