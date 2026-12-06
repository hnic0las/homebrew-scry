cask "scry" do
  version "0.4.0"
  sha256 "b881e790e8402633285385b0648114ce90e76a4861d95bd2c99d02b1720c13db"

  url "https://github.com/hnic0las/scry/releases/download/#{version}/Scry-#{version}.zip"
  name "Scry"
  desc "Merge, diff and review tool for git, with the git scry command"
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
