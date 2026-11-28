cask "scry" do
  version "0.3.0"
  sha256 "c20962630f944119ec2d3b00d6fd400ef3e9a0b8f989fe37084dd504bea7ede2"

  url "https://github.com/hnic0las/scry/releases/download/#{version}/Scry-#{version}.zip"
  name "Scry"
  desc "Merge and diff tool for git, with the git scry command"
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
