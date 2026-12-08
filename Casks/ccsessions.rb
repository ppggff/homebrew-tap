cask "ccsessions" do
  version "0.3.2"
  sha256 "b5ae47375a1ebf70a79481b3d92d5f655992587ef3c0ca1e3e39b99c2dd7825b"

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
