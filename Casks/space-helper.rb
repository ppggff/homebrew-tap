cask "space-helper" do
  version "0.1.1"
  sha256 "06a8fb791a5bc858a9c6a1b1bc9e9702ad6e75a4ac84474725023f2c6950d3cc"

  url "https://github.com/ppggff/space_helper/releases/download/v#{version}/space-helper-#{version}-darwin-arm64.zip"
  name "Space Helper"
  desc "Monitor disk space and file changes on macOS"
  homepage "https://github.com/ppggff/space_helper"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Space Helper.app"
end
