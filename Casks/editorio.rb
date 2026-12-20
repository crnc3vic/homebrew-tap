cask "editorio" do
  version "6.8"
  sha256 "f6a02edaedf0aca0f61b5874f9af5b02070137a1299f01e5c45ec78d904bd4d6"

  url "https://github.com/crnc3vic/editorio/releases/download/v#{version}/Editorio-#{version}.zip",
      verified: "github.com/crnc3vic/editorio/"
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
