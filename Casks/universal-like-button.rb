cask "universal-like-button" do
  version "0.6.0"
  sha256 "844d845e8905faac2147332f0d23990f6e8d7122b56d19340ba676780653193c"

  url "https://github.com/fluffyrabbot/ulb/releases/download/v#{version}/UniversalLikeButton-#{version}.dmg"
  name "Universal Like Button"
  desc "Drag photos, links, files, and text into reaction folders in Finder"
  homepage "https://memorysynchub.com/universal-like-button/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "Universal Like Button.app"

  uninstall quit: "com.memorysynchub.universal-like-button"

  zap trash: [
    "~/Library/Application Support/com.memorysynchub.universal-like-button",
    "~/Library/Caches/com.memorysynchub.universal-like-button",
    "~/Library/HTTPStorages/com.memorysynchub.universal-like-button",
    "~/Library/Preferences/com.memorysynchub.universal-like-button.plist",
    "~/Library/Saved Application State/com.memorysynchub.universal-like-button.savedState",
  ]
end
