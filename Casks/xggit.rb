cask "xggit" do
  version "0.1.11"
  sha256 "4e89345e56ac1251ea6c0bd4c0b9bf3cbbe00d3937a876c5be4f2277f08abff7"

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
