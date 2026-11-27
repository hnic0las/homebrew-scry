cask "scry" do
  version "0.2.0"
  sha256 "e67f19ca437ebd4ee95fd2fb2220a3a5c05c931ad1ee52fda1d1065835ecf4ae"

  url "https://github.com/hnic0las/scry/releases/download/#{version}/Scry-#{version}.zip"
  name "Scry"
  desc "Merge tool for git conflicts, with the git scry command"
  homepage "https://github.com/hnic0las/scry"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Scry.app"
  binary "#{appdir}/Scry.app/Contents/Helpers/git-scry"

  zap trash: [
    "~/Library/Preferences/io.github.hnic0las.scry.plist",
    "~/Library/Saved Application State/io.github.hnic0las.scry.savedState",
  ]
end
