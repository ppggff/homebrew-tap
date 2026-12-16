cask "space-helper" do
  version "0.3.0"
  sha256 "c247c5ec58761074e4e2a70905308d30a77b2a8fcc8e3b06bf573d9eace69881"

  url "https://github.com/ppggff/space_helper/releases/download/v#{version}/space-helper-#{version}-darwin-arm64.zip"
  name "Space Helper"
  desc "Monitor disk space and file changes on macOS"
  homepage "https://github.com/ppggff/space_helper"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Space Helper.app"
end
