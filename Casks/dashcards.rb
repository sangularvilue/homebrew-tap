cask "dashcards" do
  version "1.0,60"
  sha256 "c88c282af2c2636533a282c33b4645a8486dfb7441ffc8b0dce7f2610c00c7c2"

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
