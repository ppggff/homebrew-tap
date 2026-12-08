cask "space-helper" do
  version "0.1.0"
  sha256 "6edfd4de6f28b9d06408dfee1cee88e7d95372393ebdaba5572545ef2f5f24bd"

  url "https://github.com/ppggff/space_helper/releases/download/v#{version}/space-helper-#{version}-darwin-arm64.zip"
  name "Space Helper"
  desc "Monitor disk space and file changes on macOS"
  homepage "https://github.com/ppggff/space_helper"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Space Helper.app"
end
