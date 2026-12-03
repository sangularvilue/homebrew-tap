cask "dashcards" do
  version "1.0,50"
  sha256 "015413c9725cdb515e769ba0201faa1167e5059e6bcb0df4ce199104155e6ea0"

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
