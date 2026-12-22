cask "sharingfix" do
  version "1.3.0"
  sha256 "448052d409c3be9e82f328b05460f8b7c2e01db8924f5424cc962c68c7b27c96"

  url "https://github.com/ppggff/SharingFix/releases/download/v#{version}/SharingFix-#{version}.zip"
  name "SharingFix"
  desc "Fix keyboard shortcuts lost in Apple's Screen Sharing"
  homepage "https://github.com/ppggff/SharingFix"

  depends_on macos: :sonoma

  app "SharingFix.app"

  # The app is self-signed, not notarized. Apply the same first-launch handling as ccsessions.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/SharingFix.app"],
        writable_paths: ["SharingFix.app"],
        writable_base:  :appdir
  end

  uninstall quit: "local.ppggff.SharingFix"

  zap trash: "~/Library/Preferences/local.ppggff.SharingFix.plist"
end
