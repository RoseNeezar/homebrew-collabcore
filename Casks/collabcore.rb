cask "collabcore" do
  version "0.1.0"
  sha256 "4b70e20219da7b345fc7e146f67a8a9ef2212a75925b4020276ffbf6496660f7"

  url "https://github.com/RoseNeezar/collabcore/releases/download/v#{version}/CollabCore-#{version}-arm64.zip"
  name "CollabCore"
  desc "Shared board for developers who each run their own agents in T3 Code"
  homepage "https://github.com/RoseNeezar/collabcore"

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "CollabCore.app"

  # The build is not notarised yet, so clear the download flag that would block launch.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/CollabCore.app"]
  end

  zap trash: "~/Library/Application Support/CollabCore"
end
