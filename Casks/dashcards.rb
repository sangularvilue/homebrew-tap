cask "dashcards" do
  version "1.0,51"
  sha256 "af10e376597f441931711ae49b14eaafd777363b48659d297aebbaee79e39cbf"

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
