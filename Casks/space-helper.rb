cask "space-helper" do
  version "0.2.0"
  sha256 "ec66214e159b19210d32bfc504a7f0779c48fed35a69ef50f05fbd0846fe1c70"

  url "https://github.com/ppggff/space_helper/releases/download/v#{version}/space-helper-#{version}-darwin-arm64.zip"
  name "Space Helper"
  desc "Monitor disk space and file changes on macOS"
  homepage "https://github.com/ppggff/space_helper"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Space Helper.app"
end
