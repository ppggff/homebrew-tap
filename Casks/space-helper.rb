cask "space-helper" do
  version "0.1.2"
  sha256 "a658292bc6baaf213ea4feb1a425c52bb7e694d8740f3e508c031a08e907d559"

  url "https://github.com/ppggff/space_helper/releases/download/v#{version}/space-helper-#{version}-darwin-arm64.zip"
  name "Space Helper"
  desc "Monitor disk space and file changes on macOS"
  homepage "https://github.com/ppggff/space_helper"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Space Helper.app"
end
