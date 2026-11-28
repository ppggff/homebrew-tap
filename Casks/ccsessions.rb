cask "ccsessions" do
  version "0.3.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/ppggff/ccsessions/releases/download/v#{version}/ccsessions-#{version}.dmg"
  name "ccsessions"
  desc "Browse, back up, clean up and restore Claude Code sessions"
  homepage "https://github.com/ppggff/ccsessions"

  auto_updates true
  depends_on formula: ["ripgrep", "zstd"]
  depends_on macos: :monterey

  app "ccsessions.app"

  # The app is signed ad hoc, not with an Apple Developer ID: without the
  # quarantine Homebrew sets on downloads, Gatekeeper lets it open.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/ccsessions.app"],
        writable_paths: ["ccsessions.app"],
        writable_base:  :appdir
  end
end
