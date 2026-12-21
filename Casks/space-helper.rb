cask "space-helper" do
  version "0.4.0"
  sha256 "451952b8c765567047f840a97cddc5568838e5ebedd5ec77f739a3eb0aeee030"

  url "https://github.com/ppggff/space_helper/releases/download/v#{version}/space-helper-#{version}-darwin-arm64.zip"
  name "Space Helper"
  desc "Monitor disk space and file changes on macOS"
  homepage "https://github.com/ppggff/space_helper"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Space Helper.app"
end
