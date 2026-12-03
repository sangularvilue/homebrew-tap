cask "dashcards" do
  version "1.0,49"
  sha256 "d3c1f7d70246af4c53b4df8fe06322746c9dcc0a22249c7132bf4733050faff8"

  url "https://github.com/sangularvilue/DashCards/releases/download/v#{version.csv.first}-#{version.csv.second}/DashCards-#{version.csv.first}-#{version.csv.second}.zip"
  name "DashCards"
  desc "Phone-free classroom response cards read by a camera"
  homepage "https://dashcards.grannis.xyz/"

  depends_on macos: :sonoma

  app "DashCards.app"

  zap trash: [
    "~/Library/Containers/xyz.grannis.dashcards",
    "~/Library/Saved Application State/xyz.grannis.dashcards.savedState",
  ]
end
