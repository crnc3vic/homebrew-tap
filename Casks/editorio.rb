cask "editorio" do
  version "6.8"
  sha256 "43e4b2807ab2b1f2d5233762f5f0999c06e2adc5ff86ca4eb8d46b79f937a74c"

  url "https://github.com/crnc3vic/editorio/releases/download/v#{version}/Editorio-#{version}.zip",
      verified: "github.com/crnc3vic/editorio/"
  name "Editorio"
  desc "Markdown reader and code editor"
  homepage "https://editorio.crncevic.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Editorio.app"

  zap trash: [
    "~/Library/Application Support/Editorio",
    "~/Library/Containers/com.editorio.app",
    "~/Library/HTTPStorages/com.editorio.app",
    "~/Library/Preferences/com.editorio.app.plist",
    "~/Library/Saved Application State/com.editorio.app.savedState",
  ]
end
