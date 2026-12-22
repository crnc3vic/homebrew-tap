cask "editorio" do
  version "7.2"
  sha256 "42844c30d78cb738944acac9568c95145f4fafce86ac7ac8f457d357bf5a2d0b"

  url "https://github.com/crnc3vic/editorio/releases/download/v#{version}/Editorio-#{version}.zip"
  name "Editorio"
  desc "Markdown reader and code editor"
  homepage "https://editorio.crncevic.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Editorio.app"

  zap trash: [
    "~/Library/Application Support/Editorio",
    "~/Library/Containers/com.editorio.app",
    "~/Library/HTTPStorages/com.editorio.app",
    "~/Library/Preferences/com.editorio.app.plist",
    "~/Library/Saved Application State/com.editorio.app.savedState",
  ]
end
