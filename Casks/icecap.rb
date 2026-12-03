# The Homebrew cask for icecap. Scripts/release.sh writes build/icecap.rb from this file,
# with the version and checksum filled in, for the tap at fluffyrabbot/homebrew-tap.
cask "icecap" do
  version "0.1.4"
  sha256 "b70eec4c47b36ec8429261250476c1f39c5ee0993eeb4f00a485a42ff3f102d2"

  url "https://github.com/fluffyrabbot/icecap/releases/download/v#{version}/icecap-#{version}.dmg"
  name "icecap"
  desc "Menu bar organizer that groups icons behind a chevron"
  homepage "https://github.com/fluffyrabbot/icecap"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :tahoe

  app "icecap.app"

  uninstall quit: "com.memorysynchub.icecap"

  zap trash: [
    "~/Library/Preferences/com.memorysynchub.icecap.plist",
    "~/Library/Preferences/com.memorysynchub.icecap.spacer.plist",
  ]
end
