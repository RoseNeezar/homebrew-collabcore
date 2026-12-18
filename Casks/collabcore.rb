cask "collabcore" do
  version :latest
  sha256 :no_check

  url "https://github.com/RoseNeezar/collabcore/releases/latest/download/CollabCore-arm64.zip"
  name "CollabCore"
  desc "Shared board for developers who each run their own agents in T3 Code"
  homepage "https://github.com/RoseNeezar/collabcore"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "CollabCore.app"

  # The build is not notarised yet, so clear the download flag that would block launch.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/CollabCore.app"],
        writable_paths: ["CollabCore.app"],
        writable_base:  :appdir
  end

  zap trash: "~/Library/Application Support/CollabCore"
end
