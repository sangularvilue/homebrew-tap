cask "dashcards" do
  version "1.0"
  sha256 "b7e21246dfc09c9af8d4feb67b2dc37c49c70e175f80e27be9db1114cc5c7cfc"

  url "https://dashcards.grannis.xyz/downloads/DashCards-#{version}.zip"
  name "DashCards"
  desc "Phone-free classroom response cards read by a camera"
  homepage "https://dashcards.grannis.xyz/"

  depends_on macos: ">= :sonoma"

  app "DashCards.app"

  zap trash: [
    "~/Library/Containers/xyz.grannis.dashcards",
    "~/Library/Saved Application State/xyz.grannis.dashcards.savedState",
  ]
end
