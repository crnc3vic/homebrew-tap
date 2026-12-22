cask "editorio" do
  version "7.0"
  sha256 "551ac49fe937bc89fe044247988daf812a9b12df1bde4b024765048d516ff326"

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
