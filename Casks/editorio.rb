cask "editorio" do
  version "7.1"
  sha256 "90adfc5da18dfef25d5a053b25d179dcb3fc92e667dc536f336065bc9272950a"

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
