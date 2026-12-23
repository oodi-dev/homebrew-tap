cask "oodi" do
  version "0.0.263"
  sha256 "ea835b8e3e0df26af5d34aabbbbb283b82e214b6c37a9961d9f75bd6efe8fc61"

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
