cask "xggit" do
  version "0.1.10"
  sha256 "c561b32e0f441faf482f72bf0a5fdbecca3641718f5f4ab7efa15c33c8c80625"

  url "https://github.com/ppggff/xggit/releases/download/v#{version}/xggit-#{version}-darwin-arm64.zip"
  name "xggit"
  desc "Read Git history, review diffs, and discuss code"
  homepage "https://github.com/ppggff/xggit"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "xggit.app"
  binary "#{appdir}/xggit.app/Contents/MacOS/xggitctl"

  # The release is signed ad hoc. Apply the same first-launch handling as ccsessions.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/xggit.app"],
        writable_paths: ["xggit.app"],
        writable_base:  :appdir
  end
end
