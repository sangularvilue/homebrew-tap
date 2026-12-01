cask "dashcards" do
  version "1.0,9"
  sha256 "791566dffcb9d0ee4ceb32f1cf3170b2e02fc9af3763aba4170792c5a77fb338"

  url "https://github.com/sangularvilue/DashCards/releases/download/v#{version.csv.first}-#{version.csv.second}/DashCards-#{version.csv.first}-#{version.csv.second}.zip",
      verified: "github.com/sangularvilue/DashCards/"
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
