cask "glyf" do
  version "0.3.1"
  sha256 "ab920e2d954dd05cfb089007839e738279a62127a2a3271b99f036d92d3b3e92"

  url "https://github.com/molovo/glyf-releases/releases/download/v#{version}/Glyf.dmg",
      verified: "github.com/molovo/glyf-releases/"
  name "Glyf"
  desc "Menu bar character picker for Unicode, emoji and Nerd Font icons"
  homepage "https://glyf.molovo.co/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Glyf.app"

  zap trash: [
    "~/Library/Caches/co.molovo.glyf",
    "~/Library/HTTPStorages/co.molovo.glyf",
    "~/Library/Preferences/co.molovo.glyf.plist",
    "~/Library/Saved Application State/co.molovo.glyf.savedState",
  ]
end
