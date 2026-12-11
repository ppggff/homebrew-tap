cask "space-helper" do
  version "0.1.4"
  sha256 "a12f0350464c51a93e073d73157716b1917f858ca077ca712d45ada765cb9a56"

  url "https://github.com/ppggff/space_helper/releases/download/v#{version}/space-helper-#{version}-darwin-arm64.zip"
  name "Space Helper"
  desc "Monitor disk space and file changes on macOS"
  homepage "https://github.com/ppggff/space_helper"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Space Helper.app"
end
